/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.records

import scala.concurrent.duration.DurationInt

import cats.effect.IO
import cats.syntax.all._

import docspell.common._
import docspell.store._

import doobie.ConnectionIO
import scodec.bits.ByteVector

class RAttachmentFindAllPdfTest extends DatabaseTest {

  // running all migrations on mariadb can take longer than the default 30s
  override def munitIOTimeout = 3.minutes

  override def munitFixtures = postgresAll ++ mariaDbAll ++ h2Memory

  private val ts = Timestamp.ofMillis(1654329963743L)

  private val files1 = List(
    "pdf" -> MimeType.pdf,
    "pdf-charset" -> MimeType.pdf.withUtf8Charset,
    "xml" -> MimeType.application("xml"),
    "html" -> MimeType.html.withUtf8Charset,
    "outlook" -> MimeType.application("vnd.ms-outlook")
  )

  private val files2 = List(
    "other-pdf" -> MimeType.pdf,
    "other-html" -> MimeType.html
  )

  test("postgres: find all pdf attachments")(check(pgStore()))
  test("mariadb: find all pdf attachments")(check(mariaStore()))
  test("h2: find all pdf attachments")(check(h2Store()))

  private def check(store: Store[IO]): IO[Unit] =
    for {
      cid1 <- store.transact(insertCollective("first", files1))
      cid2 <- store.transact(insertCollective("second", files2))
      all <- findAllPdf(store, None)
      first <- findAllPdf(store, cid1.some)
      second <- findAllPdf(store, cid2.some)
    } yield {
      assertEquals(all, List("other-pdf", "pdf", "pdf-charset"))
      assertEquals(first, List("pdf", "pdf-charset"))
      assertEquals(second, List("other-pdf"))
    }

  private def findAllPdf(
      store: Store[IO],
      coll: Option[CollectiveId]
  ): IO[List[String]] =
    store
      .transact(RAttachment.findAllPdf(coll, 50))
      .map(_.id.id)
      .compile
      .toList
      .map(_.sorted)

  private def insertCollective(
      name: String,
      files: List[(String, MimeType)]
  ): ConnectionIO[CollectiveId] =
    for {
      cid <- RCollective.insert(
        RCollective(
          CollectiveId.unknown,
          Ident.unsafe(name),
          CollectiveState.Active,
          Language.English,
          integrationEnabled = true,
          ts
        )
      )
      item <- RItem.newItem[ConnectionIO](
        cid,
        name,
        "test",
        Direction.Incoming,
        ItemState.Created
      )
      _ <- RItem.insert(item)
      _ <- files.zipWithIndex.traverse_ { case ((fileName, mimetype), n) =>
        val id = Ident.unsafe(fileName)
        val key = FileCategory.AttachmentConvert.toFileKey(cid, id)
        RFileMeta.insert(RFileMeta(key, ts, mimetype, ByteSize(1), ByteVector(1))) *>
          RAttachment.insert(RAttachment(id, item.id, key, n, ts, fileName.some))
      }
    } yield cid
}
