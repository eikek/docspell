/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.joex.scanmailbox

import cats.data.NonEmptyList
import cats.effect._
import cats.syntax.all._

import docspell.backend.ops.{OJoex, OUpload}
import docspell.common._
import docspell.joex.Config
import docspell.joexapi.model.AddonSupport
import docspell.logging.Logger
import docspell.scheduler.{Context, Job, SchedulerConfig}
import docspell.store.records._
import docspell.store.{DatabaseTest, Store}

import emil.{MimeType => _, _}
import scodec.bits.ByteVector

class ScanMailboxTaskTest extends DatabaseTest {

  override def munitFixtures = h2Memory

  private val inbox = "INBOX"

  test("import every mail once, if mails stay in the folder") {
    for {
      env <- TestEnv.create(Map(inbox -> mails("a", 249)))
      _ <- env.run(chunk = 50, max = 500)
      _ <- env.assertSubmitted(mails("a", 249))
    } yield ()
  }

  test("import every mail once, if mails are moved") {
    for {
      env <- TestEnv.create(Map(inbox -> mails("b", 249)))
      _ <- env.run(chunk = 50, max = 500, _.copy(targetFolder = "done".some))
      _ <- env.assertSubmitted(mails("b", 249))
      _ <- env.assertFolder(inbox, Nil)
      _ <- env.assertFolder("done", mails("b", 249))
    } yield ()
  }

  test("import every mail once from multiple and nested folders") {
    val sub = s"$inbox/sub"
    for {
      env <- TestEnv.create(
        Map(inbox -> mails("c", 23), sub -> mails("d", 41), "other" -> mails("e", 12))
      )
      _ <- env.run(
        chunk = 5,
        max = 500,
        _.copy(folders = List(inbox, "other"), scanRecursively = true.some)
      )
      _ <- env.assertSubmitted(mails("c", 23) ++ mails("d", 41) ++ mails("e", 12))
    } yield ()
  }

  test("don't look at more than max-mails") {
    for {
      env <- TestEnv.create(Map(inbox -> mails("f", 100)))
      _ <- env.run(chunk = 10, max = 25)
      _ <- env.assertSubmitted(mails("f", 25))
    } yield ()
  }

  test("don't exceed max-mails with nested folders") {
    val sub = s"$inbox/sub"
    for {
      env <- TestEnv.create(Map(inbox -> mails("j", 20), sub -> mails("k", 20)))
      _ <- env.run(chunk = 10, max = 25, _.copy(scanRecursively = true.some))
      n <- env.countSubmitted
      _ = assertEquals(n, 25)
    } yield ()
  }

  test("find new mails behind a batch of imported ones") {
    val all = mails("g", 40)
    for {
      env <- TestEnv.create(Map(inbox -> all))
      _ <- env.markImported(all.take(35))
      _ <- env.run(chunk = 5, max = 100)
      _ <- env.assertSubmitted(all.drop(35))
    } yield ()
  }

  test("don't read the same headers over and over again") {
    for {
      env <- TestEnv.create(Map(inbox -> mails("i", 1000)))
      _ <- env.run(chunk = 50, max = 500)
      n <- env.headersRead.get
      _ = assert(n <= 3 * 500, s"$n headers were read")
    } yield ()
  }

  private def mails(prefix: String, n: Int): List[String] =
    (1 to n).toList.map(i => f"$prefix-$i%04d")

  /** Mails are represented by their id, which is also used as subject and message-id. */
  private class TestEnv(
      store: Store[IO],
      account: AccountInfo,
      imapName: Ident,
      folders: Ref[IO, Map[String, List[String]]],
      submitted: Ref[IO, List[String]],
      val headersRead: Ref[IO, Int]
  ) {

    def assertSubmitted(expect: List[String]): IO[Unit] =
      submitted.get.map(s => assertEquals(s.sorted, expect.sorted))

    def countSubmitted: IO[Int] =
      submitted.get.map(_.size)

    def assertFolder(name: String, expect: List[String]): IO[Unit] =
      folders.get.map(m => assertEquals(m.getOrElse(name, Nil).sorted, expect.sorted))

    def markImported(ids: List[String]): IO[Unit] =
      for {
        now <- Timestamp.current[IO]
        item <- RItem.newItem[IO](
          account.collectiveId,
          "mails",
          "test",
          Direction.Incoming,
          ItemState.Created
        )
        _ <- store.transact(RItem.insert(item))
        _ <- ids.zipWithIndex.traverse_ { case (mid, pos) =>
          for {
            id <- Ident.randomId[IO]
            key = FileKey(account.collectiveId, FileCategory.AttachmentSource, id)
            _ <- store.transact(
              for {
                _ <- RFileMeta.insert(
                  RFileMeta(key, now, MimeType.emls.head, ByteSize(1), ByteVector.empty)
                )
                _ <- RAttachment.insert(RAttachment(id, item.id, key, pos, now, None))
                _ <- RAttachmentArchive.insert(
                  RAttachmentArchive(id, key, None, mid.some, now)
                )
              } yield ()
            )
          } yield ()
        }
      } yield ()

    def run(
        chunk: Int,
        max: Int,
        modify: ScanMailboxArgs => ScanMailboxArgs = identity
    ): IO[Unit] = {
      val args = ScanMailboxArgs(
        account = account,
        imapConnection = imapName,
        scanRecursively = None,
        folders = List(inbox),
        receivedSince = None,
        targetFolder = None,
        deleteMail = false,
        direction = Direction.Incoming.some,
        itemFolder = None,
        fileFilter = None,
        tags = None,
        subjectFilter = None,
        language = None,
        postHandleAll = None,
        attachmentsOnly = None
      )
      ScanMailboxTask[IO](
        Config.ScanMailbox(10, chunk, max),
        store,
        FakeEmil,
        FakeUpload,
        FakeJoex
      ).run(new TestContext(modify(args)))
    }

    private object FakeUpload extends OUpload[IO] {
      def submit(
          data: OUpload.UploadData[IO],
          collectiveId: CollectiveId,
          userId: Option[Ident],
          itemId: Option[Ident]
      ): IO[OUpload.UploadResult] =
        submitted
          .update(_ ++ data.files.flatMap(_.name).map(_.stripSuffix(".eml")))
          .as(OUpload.UploadResult.success(Nil, Nil))

      def submit(
          data: OUpload.UploadData[IO],
          sourceId: Ident,
          itemId: Option[Ident]
      ): IO[OUpload.UploadResult] =
        unsupported
    }

    private object FakeJoex extends OJoex[IO] {
      def notifyAllNodes: IO[Unit] = IO.unit
      def notifyPeriodicTasks: IO[Unit] = IO.unit
      def cancelJob(job: Ident, worker: Ident): IO[Unit] = unsupported
      def getAddonSupport: IO[List[AddonSupport]] = unsupported
    }

    private object FakeEmil extends Emil[IO] {
      type C = Connection
      def connection(mc: MailConfig): Resource[IO, Connection] =
        Resource.pure(new Connection { val config = mc })
      def sender: Send[IO, Connection] = sys.error("not supported")
      val access: Access[IO, Connection] = FakeAccess
    }

    /** Like the real one, a search returns the first mails of the folder. */
    private object FakeAccess extends Access[IO, Connection] {
      private def folder(name: String) =
        MailFolder(name, NonEmptyList.of(name))

      private def op[A](fa: IO[A]): MailOp[IO, Connection, A] =
        MailOp(_ => fa)

      private def remove(mh: MailHeader): IO[Unit] =
        folders.update(_.map { case (k, v) => k -> v.filterNot(_ == mh.id) })

      def getInbox = op(IO.pure(folder(inbox)))

      def createFolder(parent: Option[MailFolder], name: String) =
        op(folders.update(_ + (name -> Nil)).as(folder(name)))

      def findFolder(parent: Option[MailFolder], name: String) =
        op(folders.get.map(m => Option.when(m.contains(name))(folder(name))))

      def search(mf: MailFolder, max: Int)(query: SearchQuery) =
        op(
          for {
            all <- folders.get.map(_.getOrElse(mf.id, Nil))
            found = all.take(max).toVector
            _ <- headersRead.update(_ + found.size)
          } yield SearchResult(
            found.map(id =>
              MailHeader.empty
                .copy(id = id, messageId = id.some, folder = mf.some, subject = id)
            ),
            all.size
          )
        )

      def loadMail(mh: MailHeader) =
        op(IO.pure(Mail[IO](mh, Headers.empty, MailBody.empty, Attachments.empty).some))

      def moveMail(mh: MailHeader, target: MailFolder) =
        op(remove(mh) *> folders.update(_ |+| Map(target.id -> List(mh.id))))

      def listFoldersRecursive(parent: Option[MailFolder]) =
        op(
          folders.get.map(
            _.keys
              .filter(k => parent.exists(p => k.startsWith(p.id + "/")))
              .toVector
              .map(folder)
          )
        )

      def getMessageCount(folder: MailFolder) = op(unsupported)
      def searchAndLoad(folder: MailFolder, max: Int)(query: SearchQuery) =
        op(unsupported)
      def loadMailRaw(mh: MailHeader) = op(unsupported)
      def copyMail(mh: MailHeader, target: MailFolder) = op(unsupported)
      def putMail(mh: Mail[IO], target: MailFolder) = op(unsupported)
      def deleteMails(mhs: Seq[MailHeader]) = op(unsupported)
      def listFolders(parent: Option[MailFolder]) = op(unsupported)
    }
  }

  private object TestEnv {
    def create(folders: Map[String, List[String]]): IO[TestEnv] = {
      val store = h2Store()
      for {
        name <- Ident.randomId[IO]
        cid <- store.transact(
          RCollective.insert(
            RCollective(
              CollectiveId.unknown,
              name,
              CollectiveState.Active,
              Language.English,
              integrationEnabled = true,
              Timestamp.Epoch
            )
          )
        )
        uid <- Ident.randomId[IO]
        user = RUser.makeDefault(
          uid,
          name,
          cid,
          Password("test"),
          AccountSource.Local,
          Timestamp.Epoch
        )
        _ <- store.transact(RUser.insert(user))
        imap <- RUserImap[IO](
          user.uid,
          name,
          "localhost",
          None,
          None,
          None,
          SSLType.NoEncryption,
          imapCertCheck = false,
          imapOAuth2 = false
        )
        _ <- store.transact(RUserImap.insert(imap))
        folderRef <- Ref[IO].of(folders)
        submitted <- Ref[IO].of(List.empty[String])
        read <- Ref[IO].of(0)
      } yield new TestEnv(
        store,
        AccountInfo(cid, name, user.uid, name),
        imap.name,
        folderRef,
        submitted,
        read
      )
    }
  }

  private class TestContext(val args: ScanMailboxArgs)
      extends Context[IO, ScanMailboxArgs] {
    val jobId: Ident = Ident.unsafe("test")
    val config: SchedulerConfig = SchedulerConfig.default(jobId)
    val logger: Logger[IO] = docspell.logging.getLogger[IO]
    def setProgress(percent: Int): IO[Unit] = IO.unit
    def isLastRetry: IO[Boolean] = IO.pure(false)
    def map[C](f: ScanMailboxArgs => C): Context[IO, C] = sys.error("not supported")
    def loadJob(implicit F: Sync[IO]): IO[Job[String]] = unsupported
  }

  private def unsupported[A]: IO[A] =
    IO.raiseError(new UnsupportedOperationException)
}
