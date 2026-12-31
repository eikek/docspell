/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.ops

import scala.concurrent.duration._

import cats.data.OptionT
import cats.effect._
import cats.syntax.all._
import fs2.Stream

import docspell.backend.ops.ODownloadAll.model.DownloadRequest
import docspell.common._
import docspell.query.ItemQuery
import docspell.scheduler.impl.JobStoreImpl
import docspell.scheduler.usertask.UserTaskScope
import docspell.store._
import docspell.store.records._

import doobie.ConnectionIO
import emil.javamail.JavaMailEmil
import emil.{MailAddress, SSLType}

/** Items, attachments and download archives must not be available to other collectives,
  * even if their id is known. Items in a folder are only available to its members.
  */
class ItemAccessTest extends DatabaseTest {

  // running all migrations on mariadb can take longer than the default 30s
  override def munitIOTimeout = 3.minutes

  override def munitFixtures = postgresAll ++ mariaDbAll ++ h2Memory

  private val ts = Timestamp.ofMillis(1654329963743L)
  private val content = "same-content"

  test("postgres: item access")(checkItems(pgStore()))
  test("mariadb: item access")(checkItems(mariaStore()))
  test("h2: item access")(checkItems(h2Store()))

  test("postgres: mail access")(checkMails(pgStore()))
  test("mariadb: mail access")(checkMails(mariaStore()))
  test("h2: mail access")(checkMails(h2Store()))

  test("postgres: download archive access")(checkDownloads(pgStore()))
  test("mariadb: download archive access")(checkDownloads(mariaStore()))
  test("h2: download archive access")(checkDownloads(h2Store()))

  private def checkItems(store: Store[IO]): IO[Unit] =
    OItemSearch[IO](store).use { search =>
      for {
        owner <- createCollective(store, "items-a", "owner")
        member <- createUser(store, owner, "member")
        colleague <- createUser(store, owner, "colleague")
        stranger <- createCollective(store, "items-b", "stranger")

        folder <- store.transact(createFolder(owner, member))
        open <- createItem(store, owner, "open", None)
        restricted <- createItem(store, owner, "restricted", folder.some)

        _ <- List(owner, member, colleague).traverse_(
          assertAccess(search, open, _, expected = true)
        )
        _ <- List(owner, member).traverse_(
          assertAccess(search, restricted, _, expected = true)
        )
        _ <- assertAccess(search, restricted, colleague, expected = false)
        _ <- List(open, restricted).traverse_(
          assertAccess(search, _, stranger, expected = false)
        )
      } yield ()
    }

  /** Checks everything that can be loaded by the id of an item or attachment. */
  private def assertAccess(
      search: OItemSearch[IO],
      id: Ident,
      account: AccountInfo,
      expected: Boolean
  ): IO[Unit] =
    List(
      "item" -> search.findItem(id, account).map(_.isDefined),
      "item preview" -> search.findItemPreview(id, account).map(_.isDefined),
      "attachment" -> search.findAttachment(id, account).map(_.isDefined),
      "source" -> search.findAttachmentSource(id, account).map(_.isDefined),
      "archive" -> search.findAttachmentArchive(id, account).map(_.isDefined),
      "preview" -> search.findAttachmentPreview(id, account).map(_.isDefined),
      "meta" -> search.findAttachmentMeta(id, account).map(_.isDefined)
    ).traverse_ { case (what, result) =>
      result.map(assertEquals(_, expected, s"$what of ${id.id} for ${account.login.id}"))
    }

  /** Sending an item via mail discloses its attachments to the recipients. There is no
    * mail server, so sending fails only after the item was found.
    */
  private def checkMails(store: Store[IO]): IO[Unit] =
    OMail[IO](store, JavaMailEmil[IO]()).use { mail =>
      val connection = Ident.unsafe("smtp")
      val address = MailAddress.unsafe(None, "test@example.com")
      val smtp = OMail.SmtpSettings(
        connection,
        "localhost",
        Some(1),
        None,
        None,
        SSLType.NoEncryption,
        smtpCertCheck = false,
        address,
        None
      )

      def assertSend(id: Ident, account: AccountInfo, expected: Boolean): IO[Unit] =
        mail
          .sendMail(
            account,
            connection,
            OMail.ItemMail(
              id,
              "test",
              List(address),
              Nil,
              Nil,
              "test",
              OMail.AttachSelection.All
            )
          )
          .map {
            case OMail.SendResult.NotFound       => false
            case OMail.SendResult.SendFailure(_) => true
            case other                           => fail(s"Unexpected result: $other")
          }
          .map(assertEquals(_, expected, s"mail of ${id.id} for ${account.login.id}"))

      for {
        owner <- createCollective(store, "mails-a", "mail-owner")
        member <- createUser(store, owner, "mail-member")
        colleague <- createUser(store, owner, "mail-colleague")
        stranger <- createCollective(store, "mails-b", "mail-stranger")
        _ <- List(owner, member, colleague, stranger).traverse_(a =>
          mail.createSmtpSettings(a.userId, smtp)
        )

        folder <- store.transact(createFolder(owner, member))
        open <- createItem(store, owner, "mail-open", None)
        restricted <- createItem(store, owner, "mail-restricted", folder.some)

        _ <- List(owner, member, colleague).traverse_(assertSend(open, _, true))
        _ <- List(owner, member).traverse_(assertSend(restricted, _, true))
        _ <- assertSend(restricted, colleague, false)
        _ <- List(open, restricted).traverse_(assertSend(_, stranger, false))
      } yield ()
    }

  private def checkDownloads(store: Store[IO]): IO[Unit] = {
    val ops = ODownloadAll[IO](store, noJobs, JobStoreImpl(store))
    val req = DownloadRequest(
      ItemQuery(ItemQuery.Expr.ValidItemStates, None),
      DownloadAllType.Converted,
      maxFiles = 10,
      maxSize = ByteSize(1024L * 1024L)
    )

    for {
      a <- createCollective(store, "zip-a", "usera")
      b <- createCollective(store, "zip-b", "userb")
      _ <- createItem(store, a, "zip-item-a", None)
      _ <- createItem(store, b, "zip-item-b", None)

      summaryA <- ops.getSummary(a, req)
      summaryB <- ops.getSummary(b, req)
      _ = assertEquals(summaryA.fileCount, 1)
      _ = assertEquals(summaryB.fileCount, 1)
      _ = assertNotEquals(summaryA.id, summaryB.id)

      // both must be able to store an archive of the same files
      _ <- List(a -> summaryA.id, b -> summaryB.id).traverse_ { case (account, id) =>
        saveFile(store, account.collectiveId, FileCategory.DownloadAll).flatMap(key =>
          store.transact(
            RDownloadQuery.insert(
              RDownloadQuery(id, account.collectiveId, key, 1, ts, None, 0)
            )
          )
        )
      }

      foreign <- ops.getFile(b.collectiveId, summaryA.id)
      _ = assert(foreign.isEmpty, "archive of another collective was returned")

      _ <- ops.deleteFile(b.collectiveId, summaryA.id)
      own <- OptionT(ops.getFile(a.collectiveId, summaryA.id))
        .semiflatMap(_.data.through(fs2.text.utf8.decode).compile.string)
        .value
      _ = assertEquals(own, content.some)

      _ <- ops.deleteFile(a.collectiveId, summaryA.id)
      deleted <- ops.getFile(a.collectiveId, summaryA.id)
      _ = assert(deleted.isEmpty, "archive was not deleted")
      other <- ops.getFile(b.collectiveId, summaryB.id)
      _ = assert(other.isDefined, "archive of another collective was deleted")
    } yield ()
  }

  private val noJobs: OJob[IO] = new OJob[IO] {
    private def unused[A]: IO[A] = IO.raiseError(new Exception("not used in this test"))
    def queueState(collective: UserTaskScope, maxResults: Int) = unused
    def cancelJob(id: Ident, collective: UserTaskScope) = unused
    def setPriority(id: Ident, collective: UserTaskScope, prio: Priority) = unused
    def getUnfinishedJobCount(collective: UserTaskScope) = unused
  }

  private def createCollective(
      store: Store[IO],
      name: String,
      login: String
  ): IO[AccountInfo] =
    for {
      cid <- store.transact(
        RCollective.insert(
          RCollective(
            CollectiveId.unknown,
            Ident.unsafe(name),
            CollectiveState.Active,
            Language.English,
            integrationEnabled = true,
            ts
          )
        )
      )
      template = AccountInfo(cid, Ident.unsafe(name), Ident.unsafe(""), Ident.unsafe(""))
      account <- createUser(store, template, login)
    } yield account

  private def createUser(
      store: Store[IO],
      in: AccountInfo,
      login: String
  ): IO[AccountInfo] = {
    val user = RUser(
      Ident.unsafe(s"uid-$login"),
      Ident.unsafe(login),
      in.collectiveId,
      Password("test"),
      UserState.Active,
      AccountSource.Local,
      None,
      0,
      None,
      ts
    )
    store
      .transact(RUser.insert(user))
      .as(in.copy(userId = user.uid, login = user.login))
  }

  private def createFolder(
      owner: AccountInfo,
      member: AccountInfo
  ): ConnectionIO[Ident] =
    for {
      folder <- RFolder
        .newFolder[ConnectionIO]("restricted", owner.collectiveId, owner.userId)
      _ <- RFolder.insert(folder)
      m <- RFolderMember.newMember[ConnectionIO](folder.id, member.userId)
      _ <- RFolderMember.insert(m)
    } yield folder.id

  /** Creates an item with one attachment, both with the same id. */
  private def createItem(
      store: Store[IO],
      account: AccountInfo,
      name: String,
      folder: Option[Ident]
  ): IO[Ident] = {
    val id = Ident.unsafe(name)
    val cid = account.collectiveId
    for {
      file <- saveFile(store, cid, FileCategory.AttachmentConvert)
      source <- saveFile(store, cid, FileCategory.AttachmentSource)
      preview <- saveFile(store, cid, FileCategory.PreviewImage)
      item <- RItem.newItem[IO](
        cid,
        name,
        "test",
        Direction.Incoming,
        ItemState.Confirmed
      )
      _ <- store.transact(
        for {
          _ <- RItem.insert(item.copy(id = id, folderId = folder))
          _ <- RAttachment.insert(RAttachment(id, id, file, 0, ts, None))
          _ <- RAttachmentSource.insert(RAttachmentSource(id, source, None, ts))
          _ <- RAttachmentArchive.insert(
            RAttachmentArchive(id, source, None, None, ts)
          )
          _ <- RAttachmentPreview.insert(RAttachmentPreview(id, preview, None, ts))
          _ <- RAttachmentMeta.insert(RAttachmentMeta.empty(id, Language.English))
        } yield ()
      )
    } yield id
  }

  private def saveFile(
      store: Store[IO],
      cid: CollectiveId,
      category: FileCategory
  ): IO[FileKey] =
    Stream
      .emit(content)
      .through(fs2.text.utf8.encode)
      .covary[IO]
      .through(store.fileRepo.save(cid, category, MimeTypeHint.filename("a.txt")))
      .compile
      .lastOrError
}
