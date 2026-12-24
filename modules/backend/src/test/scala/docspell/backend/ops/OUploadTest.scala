/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.ops

import java.util.UUID

import cats.effect._
import fs2.Stream

import docspell.common._
import docspell.scheduler.impl.JobStoreImpl
import docspell.store.records.RCollective
import docspell.store.{DatabaseTest, Store, StoreFixture}

import doobie.Fragment
import doobie.implicits._

class OUploadTest extends DatabaseTest {

  override def munitFixtures = h2Memory

  test("submit returns file keys and job ids for uploaded file") {
    val store = h2Store()
    val content = "hello-upload".getBytes("UTF-8")

    OUpload[IO](store, JobStoreImpl(store)).use { upload =>
      for {
        cid <- prepareCollective(store)
        data = OUpload.UploadData(
          multiple = true,
          meta = OUpload.UploadMeta(
            direction = None,
            sourceAbbrev = "webapp",
            folderId = None,
            validFileTypes = Seq.empty,
            skipDuplicates = false,
            fileFilter = Glob.all,
            tags = Nil,
            language = Some(Language.English),
            attachmentsOnly = None,
            flattenArchives = None,
            customData = None,
            priority = None,
            process = None,
            runAddons = None
          ),
          files = Vector(
            OUpload.File(
              Some("test.txt"),
              Some(MimeType.plain),
              Stream.emits(content).covary[IO]
            )
          ),
          priority = Priority.High,
          tracker = None
        )
        result <- upload.submit(data, cid, None, None)
      } yield result match {
        case OUpload.UploadResult.Success(files, jobs) =>
          assertEquals(files.size, 1)
          assertEquals(jobs.size, 1)
          assertEquals(files.head.collective, cid)
          assertEquals(files.head.category, FileCategory.AttachmentSource)
        case other =>
          fail(s"expected Success, got $other")
      }
    }
  }

  test("submit with process=false stores flag on process-item job args") {
    val store = h2Store()
    val content = "store-only".getBytes("UTF-8")

    OUpload[IO](store, JobStoreImpl(store)).use { upload =>
      for {
        cid <- prepareCollective(store)
        data = OUpload.UploadData(
          multiple = true,
          meta = OUpload.UploadMeta(
            direction = None,
            sourceAbbrev = "webapp",
            folderId = None,
            validFileTypes = Seq.empty,
            skipDuplicates = false,
            fileFilter = Glob.all,
            tags = Nil,
            language = Some(Language.English),
            attachmentsOnly = None,
            flattenArchives = None,
            customData = None,
            priority = None,
            process = Some(false),
            runAddons = None
          ),
          files = Vector(
            OUpload.File(
              Some("big.xlsx"),
              None,
              Stream.emits(content).covary[IO]
            )
          ),
          priority = Priority.Low,
          tracker = None
        )
        result <- upload.submit(data, cid, None, None)
        jobId <- result match {
          case OUpload.UploadResult.Success(_, jobs) =>
            jobs.headOption match {
              case Some(id) => IO.pure(id)
              case None     => IO.raiseError(new Exception("expected a job id"))
            }
          case other =>
            IO.raiseError(new Exception(s"expected Success, got $other"))
        }
        job <- store.transact(docspell.store.records.RJob.findById(jobId))
        j <- IO.fromOption(job)(new Exception("job missing"))
        args <- IO.fromEither(ProcessItemArgs.parse(j.args))
      } yield {
        assertEquals(args.meta.process, Some(false))
        assertEquals(args.meta.runAddons, None)
        assert(!args.isProcessingEnabled)
        assert(args.isRunAddonsEnabled)
      }
    }
  }

  test("submit with process=false and runAddons=false stores both flags") {
    val store = h2Store()
    val content = "inert-store".getBytes("UTF-8")

    OUpload[IO](store, JobStoreImpl(store)).use { upload =>
      for {
        cid <- prepareCollective(store)
        data = OUpload.UploadData(
          multiple = true,
          meta = OUpload.UploadMeta(
            direction = None,
            sourceAbbrev = "webapp",
            folderId = None,
            validFileTypes = Seq.empty,
            skipDuplicates = false,
            fileFilter = Glob.all,
            tags = Nil,
            language = Some(Language.English),
            attachmentsOnly = None,
            flattenArchives = None,
            customData = None,
            priority = None,
            process = Some(false),
            runAddons = Some(false)
          ),
          files = Vector(
            OUpload.File(
              Some("inert.xlsx"),
              None,
              Stream.emits(content).covary[IO]
            )
          ),
          priority = Priority.Low,
          tracker = None
        )
        result <- upload.submit(data, cid, None, None)
        jobId <- result match {
          case OUpload.UploadResult.Success(_, jobs) =>
            jobs.headOption match {
              case Some(id) => IO.pure(id)
              case None     => IO.raiseError(new Exception("expected a job id"))
            }
          case other =>
            IO.raiseError(new Exception(s"expected Success, got $other"))
        }
        job <- store.transact(docspell.store.records.RJob.findById(jobId))
        j <- IO.fromOption(job)(new Exception("job missing"))
        args <- IO.fromEither(ProcessItemArgs.parse(j.args))
      } yield {
        assertEquals(args.meta.process, Some(false))
        assertEquals(args.meta.runAddons, Some(false))
        assert(!args.isProcessingEnabled)
        assert(!args.isRunAddonsEnabled)
      }
    }
  }

  test("submitted file can be loaded by returned file key") {
    val store = h2Store()
    val content = "retrieve-me".getBytes("UTF-8")

    OUpload[IO](store, JobStoreImpl(store)).use { upload =>
      OItemSearch[IO](store).use { search =>
        for {
          cid <- prepareCollective(store)
          data = OUpload.UploadData(
            multiple = true,
            meta = OUpload.UploadMeta(
              direction = None,
              sourceAbbrev = "webapp",
              folderId = None,
              validFileTypes = Seq.empty,
              skipDuplicates = false,
              fileFilter = Glob.all,
              tags = Nil,
              language = Some(Language.English),
              attachmentsOnly = None,
              flattenArchives = None,
              customData = None,
              priority = None,
              process = None,
              runAddons = None
            ),
            files = Vector(
              OUpload.File(
                Some("doc.pdf"),
                None,
                Stream.emits(content).covary[IO]
              )
            ),
            priority = Priority.Low,
            tracker = None
          )
          result <- upload.submit(data, cid, None, None)
          file <- result match {
            case OUpload.UploadResult.Success(files, _) =>
              files.headOption match {
                case Some(f) => IO.pure(f)
                case None =>
                  IO.raiseError(new Exception("expected at least one file key"))
              }
            case other =>
              IO.raiseError(new Exception(s"expected Success, got $other"))
          }
          loaded <- search.findFile(file, cid)
          bytes <- loaded match {
            case Some(bin) => bin.data.compile.to(Array)
            case None      => IO.raiseError(new Exception("file not found via findFile"))
          }
        } yield assertEquals(bytes.toSeq, content.toSeq)
      }
    }
  }

  test("report a failure when the job cannot be stored") {
    withBrokenStore(sql"DROP TABLE job CASCADE") { (store, upload, cid) =>
      for {
        result <- upload.submit(uploadData("one.txt"), cid, None, None)
        _ = assertStoreFailure(result)
        files <- store.transact(sql"SELECT count(*) FROM filemeta".query[Int].unique)
      } yield assertEquals(files, 1)
    }
  }

  test("store no job at all if one of them fails") {
    withBrokenStore(
      sql"ALTER TABLE job ADD CONSTRAINT reject_two CHECK (args NOT LIKE '%two.txt%')"
    ) { (store, upload, cid) =>
      for {
        result <- upload.submit(uploadData("one.txt", "two.txt"), cid, None, None)
        _ = assertStoreFailure(result)
        jobs <- store.transact(sql"SELECT count(*) FROM job".query[Int].unique)
      } yield assertEquals(jobs, 0)
    }
  }

  test("report a failure when the file cannot be stored") {
    withBrokenStore(sql"DROP TABLE filechunk CASCADE") { (store, upload, cid) =>
      for {
        result <- upload.submit(uploadData("one.txt"), cid, None, None)
        _ = assertStoreFailure(result)
        jobs <- store.transact(sql"SELECT count(*) FROM job".query[Int].unique)
      } yield assertEquals(jobs, 0)
    }
  }

  test("succeed if only the source counter cannot be updated") {
    withBrokenStore(sql"DROP TABLE source CASCADE") { (store, upload, cid) =>
      for {
        result <- upload.submit(uploadData("one.txt"), cid, None, None)
        jobs <- store.transact(sql"SELECT jid FROM job".query[String].to[List])
      } yield result match {
        case OUpload.UploadResult.Success(_, jobIds) =>
          assertEquals(jobs.size, 1)
          assertEquals(jobIds.map(_.id), jobs)
        case other => fail(s"expected Success, got $other")
      }
    }
  }

  test("only a successful upload is converted to a right") {
    import OUpload.UploadResult._
    val ex = new Exception("boom")
    assertEquals(Success(Nil, Nil).toEither, Right(Success(Nil, Nil)))
    assertEquals(StoreFailure(ex).toEither, Left(ex))
    List(NoFiles, NoSource, NoItem, NoCollective).foreach(r => assert(r.toEither.isLeft))
  }

  private def assertStoreFailure(result: OUpload.UploadResult): Unit =
    result match {
      case OUpload.UploadResult.StoreFailure(_) => ()
      case other => fail(s"expected StoreFailure, got $other")
    }

  /** Runs the test on its own database that has been changed by the given statement. */
  private def withBrokenStore(change: Fragment)(
      f: (Store[IO], OUpload[IO], CollectiveId) => IO[Unit]
  ): IO[Unit] =
    (for {
      store <- StoreFixture.store(StoreFixture.memoryDB(UUID.randomUUID().toString))
      upload <- OUpload[IO](store, JobStoreImpl(store))
    } yield (store, upload)).use { case (store, upload) =>
      for {
        cid <- prepareCollective(store)
        _ <- store.transact(change.update.run)
        _ <- f(store, upload, cid)
      } yield ()
    }

  private def uploadData(fileNames: String*): OUpload.UploadData[IO] =
    OUpload.UploadData(
      multiple = true,
      meta = OUpload.UploadMeta(
        direction = None,
        sourceAbbrev = "webapp",
        folderId = None,
        validFileTypes = Seq.empty,
        skipDuplicates = false,
        fileFilter = Glob.all,
        tags = Nil,
        language = Some(Language.English),
        attachmentsOnly = None,
        flattenArchives = None,
        customData = None,
        priority = None,
        process = None,
        runAddons = None
      ),
      files = fileNames.toVector.map(name =>
        OUpload.File(
          Some(name),
          Some(MimeType.plain),
          Stream.emits(name.getBytes("UTF-8")).covary[IO]
        )
      ),
      priority = Priority.Low,
      tracker = None
    )

  private def prepareCollective(store: Store[IO]): IO[CollectiveId] =
    Ident
      .randomId[IO]
      .flatMap { name =>
        store.transact(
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
      }
}
