/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.ops

import cats.data.NonEmptyList
import cats.effect._
import cats.syntax.all._
import fs2.Stream

import docspell.backend.fulltext.CreateIndex
import docspell.common._
import docspell.ftsclient._
import docspell.logging.Logger
import docspell.scheduler.impl.JobStoreImpl
import docspell.store.records.{RCollective, RItem}
import docspell.store.{DatabaseTest, Store}

class OItemSetDeletedStateTest extends DatabaseTest {

  override def munitFixtures = h2Memory

  test("setDeletedState removes all items from the index despite an FTS error") {
    val store = h2Store()
    val id1 = Ident.unsafe("item-1")
    val id2 = Ident.unsafe("item-2")
    val id3 = Ident.unsafe("item-3")
    val removed = Ref.unsafe[IO, List[Ident]](Nil)
    val fts = new FtsClient[IO] {
      def initialize: IO[List[FtsMigration[IO]]] = IO.pure(Nil)
      def initializeNew: List[FtsMigration[IO]] = Nil
      def search(q: FtsQuery): IO[FtsResult] = IO.pure(FtsResult.empty)
      def indexData(logger: Logger[IO], data: Stream[IO, TextData]): IO[Unit] =
        IO.unit
      def updateIndex(logger: Logger[IO], data: Stream[IO, TextData]): IO[Unit] =
        IO.unit
      def updateFolder(
          logger: Logger[IO],
          itemId: Ident,
          collective: CollectiveId,
          folder: Option[Ident]
      ): IO[Unit] = IO.unit
      def removeItem(logger: Logger[IO], itemId: Ident): IO[Unit] =
        removed.update(_ :+ itemId) *>
          (if (itemId == id2) IO.raiseError(new Exception("FTS unavailable"))
           else IO.unit)
      def removeAttachment(logger: Logger[IO], attachId: Ident): IO[Unit] = IO.unit
      def clearAll(logger: Logger[IO]): IO[Unit] = IO.unit
      def clear(logger: Logger[IO], collective: CollectiveId): IO[Unit] = IO.unit
    }

    OItem[IO](store, fts, CreateIndex(fts, store), JobStoreImpl(store)).use { itemOps =>
      for {
        cid <- prepareCollective(store)
        _ <- List(id1, id2, id3).traverse_(id =>
          store.transact(RItem.insert(item(id, cid)))
        )
        n <- itemOps.setDeletedState(NonEmptyList.of(id1, id2, id3), cid)
        items <- store.transact(
          RItem.findAllByIdAndCollective(NonEmptyList.of(id1, id2, id3), cid)
        )
        seen <- removed.get
      } yield {
        assertEquals(n, 3)
        assertEquals(seen, List(id1, id2, id3))
        assert(items.forall(_.state == ItemState.Deleted))
      }
    }
  }

  private def item(id: Ident, cid: CollectiveId): RItem =
    RItem(
      id,
      cid,
      id.id,
      None,
      "test",
      Direction.Incoming,
      ItemState.Confirmed,
      None,
      None,
      None,
      None,
      None,
      Timestamp.Epoch,
      Timestamp.Epoch,
      None,
      None
    )

  private def prepareCollective(store: Store[IO]): IO[CollectiveId] =
    store.transact(
      RCollective.insert(
        RCollective(
          CollectiveId.unknown,
          Ident.unsafe("test-coll-919"),
          CollectiveState.Active,
          Language.English,
          integrationEnabled = true,
          Timestamp.Epoch
        )
      )
    )
}
