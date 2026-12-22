/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.queries

import java.time.LocalDate

import scala.concurrent.duration._

import cats.data.{NonEmptyList => Nel}
import cats.effect.IO
import cats.syntax.all._

import docspell.common._
import docspell.query.ItemQueryParser
import docspell.store._
import docspell.store.qb.DSL._
import docspell.store.qb._
import docspell.store.records._

import doobie.ConnectionIO

/** The greek capital sigma has two lowercase forms: `ς` at the end of a word and `σ`
  * everywhere else. Java picks the form by its position, databases may not.
  */
class FinalSigmaSearchTest extends DatabaseTest {

  // running all migrations on mariadb can take longer than the default 30s
  override def munitIOTimeout = 3.minutes

  override def munitFixtures = postgresAll ++ mariaDbAll ++ h2Memory

  private val upper = "ΦΑΡΟΣ ΔΕΛΤΑ"
  private val mixed = "Κήπος Άλφα"
  private val normal = "Café Müller"
  private val names = List(upper, mixed, normal)

  // search term -> names that must be found
  private val searches = List(
    "ΦΑΡΟΣ" -> List(upper),
    "φαρος" -> List(upper),
    "φαροσ" -> List(upper),
    "ΦΑΡΟΣ ΔΕΛΤΑ" -> List(upper),
    "δελτα" -> List(upper),
    "Κήπος" -> List(mixed),
    "κήποσ" -> List(mixed),
    "ΚΉΠΟΣ" -> List(mixed),
    "άλφα" -> List(mixed),
    "MÜLLER" -> List(normal),
    "café" -> List(normal),
    "ΛΟΦΟΣ" -> Nil
  )

  private val ts = Timestamp.ofMillis(1654329963743L)

  test("postgres: find names with a final sigma")(check(pgStore()))
  test("mariadb: find names with a final sigma")(check(mariaStore()))
  test("h2: find names with a final sigma")(check(h2Store()))

  private def check(store: Store[IO]): IO[Unit] =
    for {
      cid <- store.transact(insertData)
      _ <- searches.traverse_ { case (q, expected) =>
        checkContains(store, cid, q, expected)
      }
      _ <- names.traverse_(name => checkWholeName(store, cid, name))
    } yield ()

  private def checkContains(
      store: Store[IO],
      cid: CollectiveId,
      q: String,
      expected: List[String]
  ): IO[Unit] = {
    def verify(what: String, result: ConnectionIO[Vector[String]]) =
      store
        .transact(result)
        .map(r => assertEquals(r.toList.sorted, expected.sorted, s"$what: $q"))

    for {
      _ <- verify(
        "organization",
        QOrganization
          .findOrgAndContact(cid, q.some, t => Nel.of(t.name.asc))
          .map(_._1.name)
          .compile
          .toVector
      )
      _ <- verify(
        "organization ref",
        ROrganization.findAllRef(cid, q.some, t => Nel.of(t.name.asc)).map(_.map(_.name))
      )
      _ <- verify(
        "tag",
        RTag.findAll(cid, q.some, t => Nel.of(t.name.asc)).map(_.map(_.name))
      )
      _ <- verify(
        "equipment",
        REquipment.findAll(cid, q.some, t => Nel.of(t.name.asc)).map(_.map(_.name))
      )
      _ <- verify("item query", findItems(cid, s"name:\"*$q*\""))
    } yield ()
  }

  private def checkWholeName(
      store: Store[IO],
      cid: CollectiveId,
      name: String
  ): IO[Unit] =
    List(name, name.toLowerCase, name.toUpperCase).traverse_ { q =>
      for {
        tags <- store.transact(RTag.findAllByNameOrId(List(q), cid))
        _ = assertEquals(tags.map(_.name).toList, List(name), s"tag by name: $q")
        items <- store.transact(findItems(cid, s"tag:\"$q\""))
        _ = assertEquals(items.toList, List(name), s"item by tag: $q")
        others <- store.transact(
          run(
            select(RTag.T.name),
            from(RTag.T),
            RTag.T.cid === cid && RTag.T.name.notInLower(Nel.of(q))
          ).query[String].to[List]
        )
        _ = assertEquals(others.sorted, names.filter(_ != name).sorted, s"not in: $q")
      } yield ()
    }

  private def findItems(
      cid: CollectiveId,
      query: String
  ): ConnectionIO[Vector[String]] = {
    val expr = ItemQueryParser.parseUnsafe(query).expr
    val account = AccountInfo(
      cid,
      DocspellSystem.account.collective,
      Ident.unsafe("uid"),
      DocspellSystem.account.user
    )
    val q = Query(Query.Fix(account, None, None), Query.QueryExpr(expr.some))
    QItem
      .queryItems(q, LocalDate.of(2022, 6, 4), 0, Batch.all, None)
      .map(_.name)
      .compile
      .toVector
  }

  private def insertData: ConnectionIO[CollectiveId] =
    for {
      cid <- RCollective.insert(
        RCollective(
          CollectiveId.unknown,
          DocspellSystem.account.collective,
          CollectiveState.Active,
          Language.English,
          integrationEnabled = true,
          ts
        )
      )
      _ <- names.zipWithIndex.traverse_ { case (name, n) => insertNamed(cid, name, n) }
    } yield cid

  private def insertNamed(cid: CollectiveId, name: String, n: Int): ConnectionIO[Unit] = {
    val id = Ident.unsafe(s"id-$n")
    for {
      _ <- ROrganization.insert(
        ROrganization(
          id,
          cid,
          name,
          "",
          "",
          "",
          "",
          None,
          ts,
          ts,
          None,
          OrgUse.Correspondent
        )
      )
      _ <- RTag.insert(RTag(id, cid, name, None, ts))
      _ <- REquipment.insert(
        REquipment(id, cid, name, ts, ts, None, EquipmentUse.Concerning)
      )
      item <- RItem.newItem[ConnectionIO](
        cid,
        name,
        "test",
        Direction.Incoming,
        ItemState.Created
      )
      _ <- RItem.insert(item.copy(id = id))
      _ <- RTagItem.setAllTags(id, List(id))
    } yield ()
  }
}
