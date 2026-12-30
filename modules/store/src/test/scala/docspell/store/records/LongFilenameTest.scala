/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.records

import java.time.LocalDate

import cats.effect.IO
import cats.syntax.option._

import docspell.common._
import docspell.store._
import docspell.store.qb.Batch
import docspell.store.queries.{QItem, QLogin, Query}

import scodec.bits.ByteVector

/** File names are supplied by users and end up as attachment names, item names and job
  * subjects. None of these must be limited by the database.
  */
class LongFilenameTest extends DatabaseTest {

  override def munitFixtures = postgresAll ++ mariaDbAll ++ h2Memory

  private val longName = "ä" * 5000 + ".pdf"
  private val ts = Timestamp.ofMillis(1654329963743L)

  def createStore(dbms: Db): Store[IO] =
    dbms.fold(pgStore(), mariaStore(), h2Store())

  Db.all.toList.foreach { db =>
    test(s"store job with a long file name as subject ($db)") {
      val store = createStore(db)
      val job = RJob.fromJson[Unit](
        Ident.unsafe("long-name-job"),
        Ident.unsafe("process-item"),
        Ident.unsafe("group1"),
        (),
        longName,
        ts,
        Ident.unsafe("user1"),
        Priority.High,
        None
      )
      for {
        _ <- store.transact(RJob.insert(job))
        found <- store.transact(RJob.findById(job.id))
      } yield assertEquals(found.map(_.subject), longName.some)
    }

    test(s"store item and attachments with a long file name ($db)") {
      val store = createStore(db)
      for {
        cid <- store.transact(RCollective.insert(makeCollective))
        _ <- store.transact(RUser.insert(makeUser(cid)))
        fileKey = FileKey(cid, FileCategory.AttachmentSource, Ident.unsafe("file1"))
        item = makeItem(cid)
        ra = RAttachment(
          Ident.unsafe("attach1"),
          item.id,
          fileKey,
          0,
          ts,
          longName.some
        )
        _ <- store.transact(for {
          _ <- RFileMeta.insert(
            RFileMeta(fileKey, ts, MimeType.pdf, ByteSize(1), ByteVector(1))
          )
          _ <- RItem.insert(item)
          _ <- RAttachment.insert(ra)
          _ <- RAttachmentSource.insert(RAttachmentSource.of(ra))
          _ <- RAttachmentArchive.insert(RAttachmentArchive.of(ra, None))
          _ <- RAttachmentPreview.insert(
            RAttachmentPreview(ra.id, fileKey, longName.some, ts)
          )
        } yield ())

        attachment <- store.transact(RAttachment.findById(ra.id))
        source <- store.transact(RAttachmentSource.findById(ra.id))
        archive <- store.transact(RAttachmentArchive.findById(ra.id))
        preview <- store.transact(RAttachmentPreview.findById(ra.id))

        account <- store.transact(QLogin.findAccount(DocspellSystem.account)).map(_.get)
        items <- store.transact(
          QItem
            .queryItems(
              Query.all(account),
              LocalDate.of(2022, 6, 4),
              0,
              Batch.limit(10),
              None
            )
            .compile
            .toList
        )
      } yield {
        assertEquals(attachment.flatMap(_.name), longName.some)
        assertEquals(source.flatMap(_.name), longName.some)
        assertEquals(archive.flatMap(_.name), longName.some)
        assertEquals(preview.flatMap(_.name), longName.some)
        assertEquals(items.map(_.name), List(longName))
      }
    }
  }

  private def makeCollective: RCollective =
    RCollective(
      CollectiveId.unknown,
      DocspellSystem.account.collective,
      CollectiveState.Active,
      Language.English,
      integrationEnabled = true,
      ts
    )

  private def makeUser(cid: CollectiveId): RUser =
    RUser(
      Ident.unsafe("uid1"),
      DocspellSystem.account.user,
      cid,
      Password("test"),
      UserState.Active,
      AccountSource.Local,
      None,
      0,
      None,
      ts
    )

  private def makeItem(cid: CollectiveId): RItem =
    RItem(
      Ident.unsafe("item1"),
      cid,
      longName,
      None,
      "test",
      Direction.Incoming,
      ItemState.Created,
      None,
      None,
      None,
      None,
      None,
      ts,
      ts,
      None,
      None
    )
}
