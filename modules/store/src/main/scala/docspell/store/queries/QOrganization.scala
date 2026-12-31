/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.queries

import cats.data.{NonEmptyList => Nel}
import cats.implicits._
import fs2._

import docspell.common._
import docspell.store.qb.DSL._
import docspell.store.qb._
import docspell.store.records._
import docspell.store.{AddResult, Store}

import doobie._
import doobie.implicits._

object QOrganization {
  private val p = RPerson.as("p")
  private val c = RContact.as("c")
  private val org = ROrganization.as("o")

  def findOrgAndContact(
      coll: CollectiveId,
      query: Option[String],
      order: ROrganization.Table => Nel[OrderBy]
  ): Stream[ConnectionIO, (ROrganization, Vector[RContact])] = {
    val valFilter = query.map { q =>
      val v = s"%$q%"
      c.value.like(v) || org.name.like(v) || org.shortName.like(v) || org.notes.like(v)
    }
    val sql = Select(
      select(org.all, c.all),
      from(org).leftJoin(c, c.orgId === org.oid),
      org.cid === coll &&? valFilter
    ).orderBy(order(org))

    sql.build
      .query[(ROrganization, Option[RContact])]
      .stream
      .groupAdjacentBy(_._1)
      .map { case (ro, chunk) =>
        val cs = chunk.toVector.flatMap(_._2)
        (ro, cs)
      }
  }

  def getOrgAndContact(
      coll: CollectiveId,
      orgId: Ident
  ): ConnectionIO[Option[(ROrganization, Vector[RContact])]] = {
    val sql = run(
      select(org.all, c.all),
      from(org).leftJoin(c, c.orgId === org.oid),
      org.cid === coll && org.oid === orgId
    )

    sql
      .query[(ROrganization, Option[RContact])]
      .stream
      .groupAdjacentBy(_._1)
      .map { case (ro, chunk) =>
        val cs = chunk.toVector.flatMap(_._2)
        (ro, cs)
      }
      .compile
      .last
  }

  def findPersonAndContact(
      coll: CollectiveId,
      query: Option[String],
      order: (RPerson.Table, ROrganization.Table) => Nel[OrderBy]
  ): Stream[ConnectionIO, (RPerson, Option[ROrganization], Vector[RContact])] = {
    val valFilter = query
      .map(s => s"%$s%")
      .map(v => c.value.like(v) || p.name.like(v) || org.name.like(v) || p.notes.like(v))
    val sql = Select(
      select(p.all, org.all, c.all),
      from(p)
        .leftJoin(org, org.oid === p.oid && org.cid === coll)
        .leftJoin(c, c.personId === p.pid),
      p.cid === coll &&? valFilter
    ).orderBy(order(p, org))

    sql.build
      .query[(RPerson, Option[ROrganization], Option[RContact])]
      .stream
      .groupAdjacentBy(_._1)
      .map { case (rp, chunk) =>
        val cs = chunk.toVector.flatMap(_._3)
        val ro = chunk.map(_._2).head.flatten
        (rp, ro, cs)
      }
  }

  def getPersonAndContact(
      coll: CollectiveId,
      persId: Ident
  ): ConnectionIO[Option[(RPerson, Option[ROrganization], Vector[RContact])]] = {
    val sql =
      run(
        select(p.all, org.all, c.all),
        from(p)
          .leftJoin(org, p.oid === org.oid && org.cid === coll)
          .leftJoin(c, c.personId === p.pid),
        p.cid === coll && p.pid === persId
      )

    sql
      .query[(RPerson, Option[ROrganization], Option[RContact])]
      .stream
      .groupAdjacentBy(_._1)
      .map { case (rp, chunk) =>
        val cs = chunk.toVector.flatMap(_._3)
        val ro = chunk.map(_._2).head.flatten
        (rp, ro, cs)
      }
      .compile
      .last
  }

  def findPersonByContact(
      coll: CollectiveId,
      value: String,
      ck: Option[ContactKind],
      use: Option[Nel[PersonUse]]
  ): Stream[ConnectionIO, RPerson] =
    runDistinct(
      select(p.all),
      from(p).innerJoin(c, c.personId === p.pid),
      c.value.like(s"%${value.toLowerCase}%") && p.cid === coll &&?
        use.map(u => p.use.in(u)) &&?
        ck.map(k => c.kind === k)
    ).query[RPerson].stream

  def addOrg[F[_]](
      org: ROrganization,
      contacts: Seq[RContact],
      cid: CollectiveId
  ): Store[F] => F[AddResult] = {
    val insert = for {
      n <- ROrganization.insert(org)
      cs <- contacts.toList.traverse(RContact.insert)
    } yield n + cs.sum

    val exists = ROrganization.existsByName(cid, org.name)

    store => store.add(insert, exists)
  }

  def addPerson[F[_]](
      person: RPerson,
      contacts: Seq[RContact],
      cid: CollectiveId
  ): Store[F] => F[AddResult] = {
    val insert = for {
      n <- RPerson.insert(person)
      cs <- contacts.toList.traverse(RContact.insert)
    } yield n + cs.sum

    val exists = RPerson.existsByName(cid, person.name)

    store => store.add(insert, exists)
  }

  def updateOrg[F[_]](
      org: ROrganization,
      contacts: Seq[RContact],
      cid: CollectiveId
  ): Store[F] => F[AddResult] = {
    val insert = for {
      n <- ROrganization.update(org)
      d <- RContact.deleteOrg(org.oid)
      cs <- contacts.toList.traverse(RContact.insert)
    } yield n + cs.sum + d

    val update = whenOwned(ROrganization.findById(org.oid).map(_.map(_.cid)), cid)(insert)

    val exists = ROrganization.existsByName(cid, org.name)

    store => store.add(update, exists)
  }

  def updatePerson[F[_]](
      person: RPerson,
      contacts: Seq[RContact],
      cid: CollectiveId
  ): Store[F] => F[AddResult] = {
    val insert = for {
      n <- RPerson.update(person)
      d <- RContact.deletePerson(person.pid)
      cs <- contacts.toList.traverse(RContact.insert)
    } yield n + cs.sum + d

    val update = whenOwned(RPerson.findById(person.pid).map(_.map(_.cid)), cid)(insert)

    val exists = RPerson.existsByName(cid, person.name)

    store => store.add(update, exists)
  }

  def deleteOrg(orgId: Ident, collective: CollectiveId): ConnectionIO[Int] =
    whenOwned(ROrganization.findById(orgId).map(_.map(_.cid)), collective)(for {
      n0 <- RItem.removeCorrOrg(collective, orgId)
      n1 <- RContact.deleteOrg(orgId)
      n2 <- RPerson.removeOrg(orgId)
      n3 <- ROrganization.delete(orgId, collective)
    } yield n0 + n1 + n2 + n3)

  def deletePerson(personId: Ident, collective: CollectiveId): ConnectionIO[Int] =
    whenOwned(RPerson.findById(personId).map(_.map(_.cid)), collective)(for {
      n0 <- RItem.removeCorrPerson(collective, personId)
      n1 <- RItem.removeConcPerson(collective, personId)
      n2 <- RContact.deletePerson(personId)
      n3 <- RPerson.delete(personId, collective)
    } yield n0 + n1 + n2 + n3)

  /** Contacts don't know their collective, so it must be checked on what they belong to. */
  private def whenOwned(owner: ConnectionIO[Option[CollectiveId]], cid: CollectiveId)(
      change: ConnectionIO[Int]
  ): ConnectionIO[Int] =
    owner.flatMap(o => if (o.contains(cid)) change else 0.pure[ConnectionIO])
}
