/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.ops

import scala.concurrent.duration._

import cats.data.NonEmptyList
import cats.effect._
import cats.syntax.all._
import fs2.Stream

import docspell.backend.fulltext.CreateIndex
import docspell.backend.ops.OQueryBookmarks.NewBookmark
import docspell.common._
import docspell.ftsclient._
import docspell.logging.Logger
import docspell.query.ItemQueryParser
import docspell.scheduler.impl.JobStoreImpl
import docspell.scheduler.usertask.UserTaskScope
import docspell.store._
import docspell.store.queries.QOrganization
import docspell.store.records._

/** Data must not be changed by users of other collectives, even if its id is known. */
class WriteAccessTest extends DatabaseTest {

  // running all migrations on mariadb can take longer than the default 30s
  override def munitIOTimeout = 3.minutes

  override def munitFixtures = postgresAll ++ mariaDbAll ++ h2Memory

  private val ts = Timestamp.ofMillis(1654329963743L)

  test("postgres: attachments")(checkAttachments(pgStore()))
  test("mariadb: attachments")(checkAttachments(mariaStore()))
  test("h2: attachments")(checkAttachments(h2Store()))

  test("postgres: item tags and references")(checkItems(pgStore()))
  test("mariadb: item tags and references")(checkItems(mariaStore()))
  test("h2: item tags and references")(checkItems(h2Store()))

  test("postgres: metadata")(checkMetadata(pgStore()))
  test("mariadb: metadata")(checkMetadata(mariaStore()))
  test("h2: metadata")(checkMetadata(h2Store()))

  private def checkAttachments(store: Store[IO]): IO[Unit] =
    withItemOps(store) { (ops, removed) =>
      for {
        owner <- createCollective(store, "attach-a")
        other <- createCollective(store, "attach-b")
        item <- createItem(store, owner, "attach-item")
        first <- createAttachment(store, owner, item, "attach-1", 0)
        second <- createAttachment(store, owner, item, "attach-2", 1)
        scope = UserTaskScope(other)
        find = (id: Ident) => store.transact(RAttachment.findById(id))
        position = find(second).map(_.map(_.position))

        _ <- ops.moveAttachmentBefore(item, second, first, other.collectiveId)
        _ <- assertIO(position, 1.some)
        _ <- assertIO(
          ops.generatePreview(other.collectiveId, MakePreviewArgs.replace(first), scope),
          UpdateResult.notFound
        )
        _ <- assertIO(ops.deleteAttachment(first, other.collectiveId), 0)
        _ <- assertIO(find(first).map(_.isDefined), true)
        _ <- assertIO(
          store.transact(RAttachmentArchive.findById(first)).map(_.isDefined),
          true
        )
        _ <- assertIO(
          ops.setDeletedState(NonEmptyList.of(item), other.collectiveId),
          0
        )
        _ <- assertIO(removed.get, Nil)

        _ <- ops.moveAttachmentBefore(item, second, first, owner.collectiveId)
        _ <- assertIO(position, 0.some)
        _ <- assertIO(
          ops.generatePreview(
            owner.collectiveId,
            MakePreviewArgs.replace(first),
            UserTaskScope(owner)
          ),
          UpdateResult.success
        )
        _ <- ops.deleteAttachment(first, owner.collectiveId)
        _ <- assertIO(find(first), None)
        _ <- assertIO(
          ops.setDeletedState(NonEmptyList.of(item), owner.collectiveId),
          1
        )
        _ <- assertIO(removed.get, List(first, item))
      } yield ()
    }

  private def checkItems(store: Store[IO]): IO[Unit] =
    withItemOps(store) { (ops, _) =>
      for {
        a <- createCollective(store, "items-a")
        b <- createCollective(store, "items-b")
        item <- createItem(store, a, "tag-item")
        tag <- store
          .transact(RTag.insert(RTag(id("tag-b"), b.collectiveId, "tag", None, ts)))
          .as("tag-b")
        itemTags = store.transact(RTag.findByItem(item)).map(_.size)
        _ <- ops.setTags(item, List(tag), b.collectiveId)
        _ <- assertIO(itemTags, 0)

        _ <- List(a, b).traverse_(createMetadata(store, _))
        items = NonEmptyList.of(item)
        set = (from: AccountInfo) =>
          List(
            ops.setCorrOrg(items, orgId(from).some, a.collectiveId),
            ops.setCorrPerson(items, personId(from).some, a.collectiveId),
            ops.setConcPerson(items, personId(from).some, a.collectiveId),
            ops.setConcEquip(items, equipId(from).some, a.collectiveId)
          ).sequence
        refs = store
          .transact(RItem.findById(item))
          .map(
            _.toList
              .flatMap(i => List(i.corrOrg, i.corrPerson, i.concPerson, i.concEquipment))
          )
        _ <- assertIO(set(b), List.fill(4)(UpdateResult.notFound))
        _ <- assertIO(refs, List.fill(4)(None))
        _ <- assertIO(set(a), List.fill(4)(UpdateResult.success))
        _ <- assertIO(
          refs,
          List(orgId(a), personId(a), personId(a), equipId(a)).map(_.some)
        )
        _ <- assertIO(
          ops.setCorrOrg(items, None, a.collectiveId),
          UpdateResult.success
        )
      } yield ()
    }

  private def checkMetadata(store: Store[IO]): IO[Unit] =
    (OQueryBookmarks[IO](store), OSource[IO](store)).tupled.use {
      case (bookmarks, sources) =>
        for {
          owner <- createCollective(store, "meta-a")
          other <- createCollective(store, "meta-b")
          _ <- createMetadata(store, owner)
          org = organization(owner)
          pers = person(owner)
          contacts = store.transact(
            (RContact.findAllOrg(org.oid), RContact.findAllPerson(pers.pid))
              .mapN((o, p) => (o.size, p.size))
          )
          foreignOrg = org.copy(cid = other.collectiveId, name = "changed")
          foreignPers = pers.copy(cid = other.collectiveId, name = "changed")
          _ <- QOrganization.updateOrg(foreignOrg, Nil, other.collectiveId)(store)
          _ <- QOrganization.updatePerson(foreignPers, Nil, other.collectiveId)(store)
          _ <- store.transact(QOrganization.deleteOrg(org.oid, other.collectiveId))
          _ <- store.transact(QOrganization.deletePerson(pers.pid, other.collectiveId))
          _ <- assertIO(contacts, (1, 1))
          _ <- assertIO(
            store.transact(RPerson.findById(pers.pid)).map(_.flatMap(_.oid)),
            org.oid.some
          )

          _ <- store.transact(
            RTag.insert(RTag(id("source-tag"), owner.collectiveId, "tag", None, ts))
          )
          source = RSource(
            id("source"),
            owner.collectiveId,
            "source",
            None,
            0,
            enabled = true,
            Priority.Low,
            ts,
            None,
            None,
            None,
            attachmentsOnly = false
          )
          _ <- sources.add(source, List("source-tag"))
          sourceTags = store.transact(RTag.findBySource(source.sid)).map(_.size)
          _ <- sources.update(source.copy(cid = other.collectiveId), Nil)
          _ <- sources.delete(source.sid, other.collectiveId)
          _ <- assertIO(sourceTags, 1)

          bookmark = NewBookmark(
            "mine",
            None,
            ItemQueryParser.parseUnsafe("name:test"),
            personal = false
          )
          _ <- assertIO(bookmarks.create(owner, bookmark), AddResult.Success)
          all = bookmarks.getAll(owner)
          bid <- all.map(_.head.id)
          _ <- assertIO(
            bookmarks.update(other, bid, bookmark.copy(name = "changed")),
            UpdateResult.notFound
          )
          _ <- assertIO(all.map(_.map(_.name).toList), List("mine"))

          // a person referring to a foreign organization must not disclose it
          spy = person(other).copy(oid = org.oid.some)
          _ <- store.transact(RPerson.insert(spy))
          _ <- assertIO(
            store
              .transact(QOrganization.getPersonAndContact(other.collectiveId, spy.pid))
              .map(_.map(_._2)),
            Some(None)
          )
          _ <- store.transact(RPerson.delete(spy.pid, other.collectiveId))

          // the owner can still change everything
          _ <- assertIO(
            bookmarks.update(owner, bid, bookmark.copy(name = "changed")),
            UpdateResult.success
          )
          _ <- sources.update(source, Nil)
          _ <- assertIO(sourceTags, 0)
          _ <- QOrganization.updateOrg(org, Nil, owner.collectiveId)(store)
          _ <- assertIO(contacts, (0, 1))
          _ <- store.transact(QOrganization.deletePerson(pers.pid, owner.collectiveId))
          _ <- store.transact(QOrganization.deleteOrg(org.oid, owner.collectiveId))
          _ <- assertIO(store.transact(RPerson.findById(pers.pid)), None)
          _ <- assertIO(store.transact(ROrganization.findById(org.oid)), None)
        } yield ()
    }

  private def withItemOps(
      store: Store[IO]
  )(f: (OItem[IO], Ref[IO, List[Ident]]) => IO[Unit]): IO[Unit] =
    Ref.of[IO, List[Ident]](Nil).flatMap { removed =>
      val fts = recordRemovals(removed)
      OItem[IO](store, fts, CreateIndex(fts, store), JobStoreImpl(store))
        .use(f(_, removed))
    }

  /** Collects the ids that are removed from the full-text index. */
  private def recordRemovals(removed: Ref[IO, List[Ident]]): FtsClient[IO] =
    new FtsClient[IO] {
      def initialize = IO.pure(Nil)
      def initializeNew = Nil
      def search(q: FtsQuery) = IO.pure(FtsResult.empty)
      def indexData(logger: Logger[IO], data: Stream[IO, TextData]) = IO.unit
      def updateIndex(logger: Logger[IO], data: Stream[IO, TextData]) = IO.unit
      def updateFolder(
          logger: Logger[IO],
          itemId: Ident,
          collective: CollectiveId,
          folder: Option[Ident]
      ) = IO.unit
      def removeItem(logger: Logger[IO], itemId: Ident) =
        removed.update(_ :+ itemId)
      def removeAttachment(logger: Logger[IO], attachId: Ident) =
        removed.update(_ :+ attachId)
      def clearAll(logger: Logger[IO]) = IO.unit
      def clear(logger: Logger[IO], collective: CollectiveId) = IO.unit
    }

  private def id(s: String): Ident = Ident.unsafe(s)
  private def orgId(a: AccountInfo) = id(s"org-${a.collective.id}")
  private def personId(a: AccountInfo) = id(s"person-${a.collective.id}")
  private def equipId(a: AccountInfo) = id(s"equip-${a.collective.id}")

  private def organization(a: AccountInfo) =
    ROrganization(
      orgId(a),
      a.collectiveId,
      "org",
      "",
      "",
      "",
      "",
      None,
      ts,
      ts,
      None,
      OrgUse.Correspondent
    )

  private def person(a: AccountInfo) =
    RPerson(
      personId(a),
      a.collectiveId,
      "person",
      "",
      "",
      "",
      "",
      None,
      ts,
      ts,
      orgId(a).some,
      PersonUse.Both
    )

  private def createMetadata(store: Store[IO], a: AccountInfo): IO[Unit] = {
    def contact(name: String, person: Option[Ident], org: Option[Ident]) =
      RContact(id(s"$name-${a.collective.id}"), "123", ContactKind.Phone, person, org, ts)

    store.transact(
      for {
        _ <- ROrganization.insert(organization(a))
        _ <- RPerson.insert(person(a))
        _ <- RContact.insert(contact("co", None, orgId(a).some))
        _ <- RContact.insert(contact("cp", personId(a).some, None))
        _ <- REquipment.insert(
          REquipment(
            equipId(a),
            a.collectiveId,
            "equip",
            ts,
            ts,
            None,
            EquipmentUse.Concerning
          )
        )
      } yield ()
    )
  }

  private def createCollective(store: Store[IO], name: String): IO[AccountInfo] = {
    val uid = id(s"uid-$name")
    for {
      cid <- store.transact(
        RCollective.insert(
          RCollective(
            CollectiveId.unknown,
            id(name),
            CollectiveState.Active,
            Language.English,
            integrationEnabled = true,
            ts
          )
        )
      )
      _ <- store.transact(
        RUser.insert(
          RUser(
            uid,
            id("user"),
            cid,
            Password("test"),
            UserState.Active,
            AccountSource.Local,
            None,
            0,
            None,
            ts
          )
        )
      )
    } yield AccountInfo(cid, id(name), uid, id("user"))
  }

  private def createItem(store: Store[IO], a: AccountInfo, name: String): IO[Ident] =
    RItem
      .newItem[IO](
        a.collectiveId,
        name,
        "test",
        Direction.Incoming,
        ItemState.Confirmed
      )
      .flatMap(item => store.transact(RItem.insert(item.copy(id = id(name)))))
      .as(id(name))

  private def createAttachment(
      store: Store[IO],
      a: AccountInfo,
      item: Ident,
      name: String,
      position: Int
  ): IO[Ident] = {
    def save(category: FileCategory) =
      Stream
        .emit(name)
        .through(fs2.text.utf8.encode)
        .covary[IO]
        .through(
          store.fileRepo.save(a.collectiveId, category, MimeTypeHint.filename("a.txt"))
        )
        .compile
        .lastOrError

    for {
      file <- save(FileCategory.AttachmentConvert)
      source <- save(FileCategory.AttachmentSource)
      archive <- save(FileCategory.AttachmentSource)
      _ <- store.transact(
        for {
          _ <- RAttachment.insert(RAttachment(id(name), item, file, position, ts, None))
          _ <- RAttachmentSource.insert(RAttachmentSource(id(name), source, None, ts))
          _ <- RAttachmentArchive.insert(
            RAttachmentArchive(id(name), archive, None, None, ts)
          )
        } yield ()
      )
    } yield id(name)
  }
}
