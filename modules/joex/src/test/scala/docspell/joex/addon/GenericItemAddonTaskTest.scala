/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.joex.addon

import cats.effect._
import docspell.addons._
import docspell.backend.joex.AddonOps
import docspell.common._
import docspell.joex.process.ItemData
import docspell.logging.Logger
import docspell.scheduler.{Context, Job, SchedulerConfig}
import docspell.store.Store
import docspell.store.records.RItem
import munit.CatsEffectSuite

class GenericItemAddonTaskTest extends CatsEffectSuite {

  private val logger = docspell.logging.getLogger[IO]

  private val data = ItemData(
    item = RItem(
      Ident.unsafe("item-1"),
      CollectiveId.unknown,
      "test",
      None,
      "test",
      Direction.Incoming,
      ItemState.Created,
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

  private val ctx = new Context[IO, Unit] {
    val jobId: Ident = Ident.unsafe("test")
    val args: Unit = ()
    val config: SchedulerConfig = SchedulerConfig.default(jobId)
    val logger: Logger[IO] = GenericItemAddonTaskTest.this.logger
    def setProgress(percent: Int): IO[Unit] = IO.unit
    def isLastRetry: IO[Boolean] = IO.pure(false)
    def map[C](f: Unit => C): Context[IO, C] = ???
    def loadJob(implicit F: Sync[IO]): IO[Job[String]] = ???
  }

  private class FakeAddonOps(result: AddonResult) extends AddonOps[IO] {
    def execAll(
        collective: CollectiveId,
        trigger: Set[AddonTriggerType],
        runConfigIds: Set[Ident],
        logger: Option[Logger[IO]]
    )(middleware: Middleware[IO]): IO[AddonOps.ExecResult] =
      IO.pure(
        AddonOps.ExecResult(
          List(AddonExecutionResult(List(result), pure = true)),
          Nil
        )
      )

    def execById(collective: CollectiveId, runConfigId: Ident, logger: Logger[IO])(
        middleware: Middleware[IO]
    ): IO[AddonOps.ExecResult] =
      IO.raiseError(new UnsupportedOperationException)

    def findAddonRefs(
        collective: CollectiveId,
        trigger: Set[AddonTriggerType],
        runConfigIds: Set[Ident]
    ): IO[List[AddonOps.AddonRunConfigRef]] =
      IO.pure(Nil)

    def findAddonRef(
        collective: CollectiveId,
        runConfigId: Ident
    ): IO[Option[AddonOps.AddonRunConfigRef]] =
      IO.pure(None)

    def getExecutor(cfg: AddonExecutorConfig): IO[AddonExecutor[IO]] =
      IO.raiseError(new UnsupportedOperationException)
  }

  test("fail when a final addon fails") {
    val ops = new FakeAddonOps(AddonResult.executionError(125))
    val task = GenericItemAddonTask[IO](
      ops,
      null.asInstanceOf[Store[IO]],
      AddonTriggerType.FinalProcessItem,
      Set.empty
    )(CollectiveId.unknown, data, None)

    task.run(ctx).attempt.map {
      case Left(err) =>
        assert(err.getMessage.contains("Addon execution failed"), err.getMessage)
      case Right(_) =>
        fail("expected addon failure to fail the task")
    }
  }

  test("return item data when final addons succeed") {
    val ops = new FakeAddonOps(AddonResult.emptySuccess)
    val task = GenericItemAddonTask[IO](
      ops,
      null.asInstanceOf[Store[IO]],
      AddonTriggerType.FinalProcessItem,
      Set.empty
    )(CollectiveId.unknown, data, None)

    task.run(ctx).map(result => assertEquals(result, data))
  }
}
