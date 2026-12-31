/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.joex.process

import cats.effect._
import cats.~>
import fs2.Stream

import docspell.analysis.TextAnalyser
import docspell.backend.joex.AddonOps
import docspell.backend.ops.OItem
import docspell.common._
import docspell.ftsclient.FtsClient
import docspell.joex.Config
import docspell.joex.analysis.RegexNerFile
import docspell.logging.Logger
import docspell.scheduler.{Context, Job, SchedulerConfig}
import docspell.store.{AddResult, Db, Store}
import docspell.store.file.{FileRepository, FileRepositoryConfig}
import docspell.store.records.RItem

import doobie.{ConnectionIO, Transactor}
import munit.CatsEffectSuite

class ItemHandlerTest extends CatsEffectSuite {

  private val logger = docspell.logging.getLogger[IO]

  private val args = ProcessItemArgs(
    ProcessItemArgs.ProcessMeta(
      collective = CollectiveId.unknown,
      itemId = None,
      language = Language.English,
      direction = None,
      sourceAbbrev = "test",
      folderId = None,
      validFileTypes = Seq.empty,
      skipDuplicate = false,
      fileFilter = None,
      tags = None,
      reprocess = false,
      attachmentsOnly = None,
      customData = None,
      process = Some(false),
      runAddons = Some(false)
    ),
    Nil
  )

  private val ctx = new Context[IO, ProcessItemArgs] {
    val jobId: Ident = Ident.unsafe("test")
    val args: ProcessItemArgs = ItemHandlerTest.this.args
    val config: SchedulerConfig = SchedulerConfig.default(jobId)
    val logger: Logger[IO] = ItemHandlerTest.this.logger
    def setProgress(percent: Int): IO[Unit] = IO.unit
    def isLastRetry: IO[Boolean] = IO.pure(true)
    def map[C](f: ProcessItemArgs => C): Context[IO, C] = ???
    def loadJob(implicit F: Sync[IO]): IO[Job[String]] = ???
  }

  private def data(state: ItemState) = ItemData(
    item = RItem(
      Ident.unsafe("item-1"),
      CollectiveId.unknown,
      "test",
      None,
      "test",
      Direction.Incoming,
      state,
      None,
      None,
      None,
      None,
      None,
      Timestamp.ofMillis(0),
      Timestamp.ofMillis(0),
      None,
      None
    ),
    attachments = Vector.empty,
    metas = Vector.empty,
    dateLabels = Vector.empty,
    originFile = Map.empty,
    givenMeta = MetaProposalList.empty,
    tags = Nil,
    classifyProposals = MetaProposalList.empty,
    classifyTags = Nil,
    customData = None
  )

  private class RecordingStore extends Store[IO] {
    var transactCount = 0

    def transform: ConnectionIO ~> IO = ???

    def transact[A](prg: ConnectionIO[A]): IO[A] = IO {
      transactCount += 1
      null.asInstanceOf[A]
    }

    def transact[A](prg: Stream[ConnectionIO, A]): Stream[IO, A] = ???

    def fileRepo: FileRepository[IO] = ???

    def createFileRepository(
        cfg: FileRepositoryConfig,
        withAttributeStore: Boolean
    ): FileRepository[IO] = ???

    def add(
        insert: ConnectionIO[Int],
        exists: ConnectionIO[Boolean]
    ): IO[AddResult] = ???

    def transactor: Transactor[IO] = ???

    def dbms: Db = ???
  }

  test("mark item created when processing succeeds on the last retry") {
    val store = new RecordingStore
    val item = data(ItemState.Created)
    val task = ItemHandler.safeProcess[IO](
      null.asInstanceOf[Config],
      store,
      null.asInstanceOf[OItem[IO]],
      null.asInstanceOf[FtsClient[IO]],
      null.asInstanceOf[TextAnalyser[IO]],
      null.asInstanceOf[RegexNerFile[IO]],
      null.asInstanceOf[AddonOps[IO]]
    )(item)

    task.run(ctx).map { result =>
      assertEquals(result, item)
      assertEquals(store.transactCount, 1)
    }
  }
}
