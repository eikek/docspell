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

/** Page counts and previews can only be created for pdf files. Other files must not be
  * returned, because they would be submitted for processing again and again.
  */
class RAttachmentMissingDataTest extends DatabaseTest {

  // running all migrations on mariadb can take longer than the default 30s
  override def munitIOTimeout = 3.minutes

  override def munitFixtures = postgresAll ++ mariaDbAll ++ h2Memory

  private val ts = Timestamp.ofMillis(1654329963743L)

  sealed private trait Meta
  private case object NoMeta extends Meta
  private case class WithMeta(pages: Option[Int]) extends Meta

  private case class TestFile(
      name: String,
      mimetype: MimeType,
      hasPreview: Boolean,
      meta: Meta
  )

  private val xml = MimeType.application("xml")
  private val outlook = MimeType.application("vnd.ms-outlook")

  // files are inserted from newest to oldest
  private val files1 = List(
    TestFile("pdf-new", MimeType.pdf, hasPreview = false, WithMeta(None)),
    TestFile(
      "pdf-charset",
      MimeType.pdf.withUtf8Charset,
      hasPreview = false,
      WithMeta(None)
    ),
    TestFile("pdf-done", MimeType.pdf, hasPreview = true, WithMeta(Some(2))),
    TestFile("pdf-only-preview", MimeType.pdf, hasPreview = true, WithMeta(None)),
    TestFile("pdf-only-pages", MimeType.pdf, hasPreview = false, WithMeta(Some(1))),
    TestFile("pdf-no-meta", MimeType.pdf, hasPreview = false, NoMeta),
    TestFile("xml", xml, hasPreview = false, WithMeta(None)),
    TestFile("xml-no-meta", xml, hasPreview = false, NoMeta),
    TestFile("html", MimeType.html.withUtf8Charset, hasPreview = false, WithMeta(None)),
    TestFile("outlook", outlook, hasPreview = false, WithMeta(None))
  )

  private val files2 = List(
    TestFile("other-pdf", MimeType.pdf, hasPreview = false, WithMeta(None)),
    TestFile("other-html", MimeType.html, hasPreview = false, WithMeta(None))
  )

  // sorted by creation date, oldest first
  private val noPreview1 = List("pdf-no-meta", "pdf-only-pages", "pdf-charset", "pdf-new")
  private val noPreview2 = List("other-pdf")
  private val noPageCount =
    List("pdf-new", "pdf-charset", "pdf-only-preview", "pdf-no-meta", "other-pdf")

  test("postgres: find only pdfs without preview")(checkPreview(pgStore()))
  test("postgres: find only pdfs without page count")(checkPageCount(pgStore()))
  test("mariadb: find only pdfs without preview")(checkPreview(mariaStore()))
  test("mariadb: find only pdfs without page count")(checkPageCount(mariaStore()))
  test("h2: find only pdfs without preview")(checkPreview(h2Store()))
  test("h2: find only pdfs without page count")(checkPageCount(h2Store()))

  private def checkPreview(store: Store[IO]): IO[Unit] =
    withData(store) { (cid1, cid2) =>
      for {
        all <- findWithoutPreview(None)
        first <- findWithoutPreview(cid1.some)
        second <- findWithoutPreview(cid2.some)
      } yield {
        // files of the second collective are older
        assertEquals(all, noPreview2 ++ noPreview1)
        assertEquals(first, noPreview1)
        assertEquals(second, noPreview2)
      }
    }

  private def checkPageCount(store: Store[IO]): IO[Unit] =
    withData(store) { (_, _) =>
      RAttachment
        .findAllWithoutPageCount(50)
        .map(_.id.id)
        .compile
        .toList
        .map(ids => assertEquals(ids.sorted, noPageCount.sorted))
    }

  private def findWithoutPreview(coll: Option[CollectiveId]): ConnectionIO[List[String]] =
    RAttachment.findWithoutPreview(coll, 50).map(_.id.id).compile.toList

  /** Runs the check in the same transaction as the inserts and rolls back afterwards, so
    * the tests can share a database.
    */
  private def withData(
      store: Store[IO]
  )(check: (CollectiveId, CollectiveId) => ConnectionIO[Unit]): IO[Unit] =
    store.transact(
      for {
        cid1 <- insertCollective("first", files1, ts)
        cid2 <- insertCollective("second", files2, ts.minus(Duration.days(1)))
        _ <- check(cid1, cid2)
        _ <- doobie.FC.rollback
      } yield ()
    )

  private def insertCollective(
      name: String,
      files: List[TestFile],
      newest: Timestamp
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
      _ <- files.zipWithIndex.traverse_ { case (file, n) =>
        insertFile(cid, item.id, file, n, newest.minus(Duration.minutes(n.toLong)))
      }
    } yield cid

  private def insertFile(
      cid: CollectiveId,
      itemId: Ident,
      file: TestFile,
      position: Int,
      created: Timestamp
  ): ConnectionIO[Unit] = {
    val id = Ident.unsafe(file.name)
    val fileKey = FileCategory.AttachmentConvert.toFileKey(cid, id)
    val previewKey = FileCategory.PreviewImage.toFileKey(cid, id)
    for {
      _ <- insertFileMeta(fileKey, file.mimetype)
      _ <- RAttachment.insert(
        RAttachment(id, itemId, fileKey, position, created, file.name.some)
      )
      _ <- (insertFileMeta(previewKey, MimeType.png) *>
        RAttachmentPreview.insert(RAttachmentPreview(id, previewKey, None, created)))
        .whenA(file.hasPreview)
      _ <- file.meta match {
        case NoMeta => ().pure[ConnectionIO]
        case WithMeta(pages) =>
          RAttachmentMeta
            .insert(RAttachmentMeta.empty(id, Language.English).withPageCount(pages))
            .void
      }
    } yield ()
  }

  private def insertFileMeta(key: FileKey, mimetype: MimeType): ConnectionIO[Int] =
    RFileMeta.insert(RFileMeta(key, ts, mimetype, ByteSize(1), ByteVector(1)))
}
