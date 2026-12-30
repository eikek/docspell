/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.records

import cats.data.NonEmptyList
import cats.implicits._
import fs2.Stream

import docspell.common.{FileKey, _}
import docspell.store.qb.DSL._
import docspell.store.qb._

import doobie._
import doobie.implicits._

case class RAttachment(
    id: Ident,
    itemId: Ident,
    fileId: FileKey,
    position: Int,
    created: Timestamp,
    name: Option[String]
) {}

object RAttachment {
  final case class Table(alias: Option[String]) extends TableDef {
    val tableName = "attachment"

    val id = Column[Ident]("attachid", this)
    val itemId = Column[Ident]("itemid", this)
    val fileId = Column[FileKey]("filemetaid", this)
    val position = Column[Int]("position", this)
    val created = Column[Timestamp]("created", this)
    val name = Column[String]("name", this)
    val all = NonEmptyList.of[Column[_]](id, itemId, fileId, position, created, name)
  }

  /** Pattern to select pdf files by their mimetype */
  private val pdfType = "application/pdf%"

  val T = Table(None)
  def as(alias: String): Table =
    Table(Some(alias))

  def insert(v: RAttachment): ConnectionIO[Int] =
    DML.insert(
      T,
      T.all,
      fr"${v.id},${v.itemId},${v.fileId},${v.position},${v.created},${v.name}"
    )

  def decPositions(iId: Ident, lowerBound: Int, upperBound: Int): ConnectionIO[Int] =
    DML.update(
      T,
      where(
        T.itemId === iId && T.position >= lowerBound && T.position <= upperBound
      ),
      DML.set(T.position.decrement(1))
    )

  def incPositions(iId: Ident, lowerBound: Int, upperBound: Int): ConnectionIO[Int] =
    DML.update(
      T,
      where(
        T.itemId === iId && T.position >= lowerBound && T.position <= upperBound
      ),
      DML.set(T.position.increment(1))
    )

  def nextPosition(itemId: Ident): ConnectionIO[Int] =
    for {
      max <- Select(max(T.position).s, from(T), T.itemId === itemId).build
        .query[Option[Int]]
        .unique
    } yield max.map(_ + 1).getOrElse(0)

  def updateFileIdAndName(
      attachId: Ident,
      fId: FileKey,
      fname: Option[String]
  ): ConnectionIO[Int] =
    DML.update(
      T,
      T.id === attachId,
      DML.set(T.fileId.setTo(fId), T.name.setTo(fname))
    )

  def updateFileId(
      attachId: Ident,
      fId: FileKey
  ): ConnectionIO[Int] =
    DML.update(
      T,
      T.id === attachId,
      DML.set(T.fileId.setTo(fId))
    )

  def updateItemId(attachId: Ident, itemId: Ident, pos: Int): ConnectionIO[Int] =
    DML.update(
      T,
      T.id === attachId,
      DML.set(
        T.itemId.setTo(itemId),
        T.position.setTo(pos)
      )
    )

  def updatePosition(attachId: Ident, pos: Int): ConnectionIO[Int] =
    DML.update(T, T.id === attachId, DML.set(T.position.setTo(pos)))

  def findById(attachId: Ident): ConnectionIO[Option[RAttachment]] =
    run(select(T.all), from(T), T.id === attachId).query[RAttachment].option

  def findMeta(attachId: Ident): ConnectionIO[Option[RFileMeta]] = {
    val m = RFileMeta.as("m")
    val a = RAttachment.as("a")
    Select(
      select(m.all),
      from(a)
        .innerJoin(m, a.fileId === m.id),
      a.id === attachId
    ).build.query[RFileMeta].option
  }

  def updateName(
      attachId: Ident,
      collective: CollectiveId,
      aname: Option[String]
  ): ConnectionIO[Int] = {
    val update = DML.update(T, T.id === attachId, DML.set(T.name.setTo(aname)))
    for {
      exists <- existsByIdAndCollective(attachId, collective)
      n <- if (exists) update else 0.pure[ConnectionIO]
    } yield n
  }

  def findByIdAndCollective(
      attachId: Ident,
      collective: CollectiveId
  ): ConnectionIO[Option[RAttachment]] = {
    val a = RAttachment.as("a")
    val i = RItem.as("i")
    Select(
      select(a.all),
      from(a).innerJoin(i, a.itemId === i.id),
      a.id === attachId && i.cid === collective
    ).build.query[RAttachment].option
  }

  def findByItem(id: Ident): ConnectionIO[Vector[RAttachment]] =
    run(select(T.all), from(T), T.itemId === id).query[RAttachment].to[Vector]

  def existsByIdAndCollective(
      attachId: Ident,
      collective: CollectiveId
  ): ConnectionIO[Boolean] = {
    val a = RAttachment.as("a")
    val i = RItem.as("i")
    Select(
      count(a.id).s,
      from(a)
        .innerJoin(i, a.itemId === i.id),
      i.cid === collective && a.id === attachId
    ).build.query[Int].unique.map(_ > 0)
  }

  def findByItemAndCollective(
      id: Ident,
      coll: CollectiveId
  ): ConnectionIO[Vector[RAttachment]] = {
    val a = RAttachment.as("a")
    val i = RItem.as("i")
    Select(
      select(a.all),
      from(a)
        .innerJoin(i, i.id === a.itemId),
      a.itemId === id && i.cid === coll
    ).build.query[RAttachment].to[Vector]
  }

  def findByItemCollectiveSource(
      id: Ident,
      coll: CollectiveId,
      fileIds: NonEmptyList[FileKey]
  ): ConnectionIO[Vector[RAttachment]] = {
    val i = RItem.as("i")
    val a = RAttachment.as("a")
    val s = RAttachmentSource.as("s")
    val r = RAttachmentArchive.as("r")

    Select(
      select(a.all),
      from(a)
        .innerJoin(i, i.id === a.itemId)
        .leftJoin(s, s.id === a.id)
        .leftJoin(r, r.id === a.id),
      i.id === id && i.cid === coll &&
        (a.fileId.in(fileIds) || s.fileId.in(fileIds) || r.fileId.in(fileIds))
    ).build.query[RAttachment].to[Vector]
  }

  def findByItemAndCollectiveWithMeta(
      id: Ident,
      coll: CollectiveId
  ): ConnectionIO[Vector[(RAttachment, RFileMeta)]] = {
    val a = RAttachment.as("a")
    val m = RFileMeta.as("m")
    val i = RItem.as("i")
    Select(
      select(a.all, m.all),
      from(a)
        .innerJoin(m, a.fileId === m.id)
        .innerJoin(i, a.itemId === i.id),
      a.itemId === id && i.cid === coll
    ).build.query[(RAttachment, RFileMeta)].to[Vector]
  }

  def findByItemWithMeta(id: Ident): ConnectionIO[Vector[(RAttachment, RFileMeta)]] = {
    val a = RAttachment.as("a")
    val m = RFileMeta.as("m")
    Select(
      select(a.all, m.all),
      from(a)
        .innerJoin(m, a.fileId === m.id),
      a.itemId === id
    ).orderBy(a.position.asc).build.query[(RAttachment, RFileMeta)].to[Vector]
  }

  /** Deletes the attachment and its related source and meta records. */
  def delete(attachId: Ident): ConnectionIO[Int] =
    for {
      n0 <- RAttachmentMeta.delete(attachId)
      n1 <- RAttachmentSource.delete(attachId)
      n2 <- RAttachmentPreview.delete(attachId)
      n3 <- DML.delete(T, T.id === attachId)
    } yield n0 + n1 + n2 + n3

  def findItemAndLanguage(
      attachId: Ident
  ): ConnectionIO[Option[(Ident, Option[Language])]] = {
    val a = RAttachment.as("a")
    val m = RAttachmentMeta.as("m")

    Select(
      select(a.itemId, m.language),
      from(a).leftJoin(m, m.id === a.id),
      a.id === attachId
    ).build.query[(Ident, Option[Language])].option
  }

  /** Finds all attachments that are pdf files, optionally of a single collective. */
  def findAllPdf(
      coll: Option[CollectiveId],
      chunkSize: Int
  ): Stream[ConnectionIO, RAttachment] = {
    val pdfType = "application/pdf%"
    val a = RAttachment.as("a")
    val i = RItem.as("i")
    val m = RFileMeta.as("m")

    val baseJoin = from(a).innerJoin(m, m.id === a.fileId)
    Select(
      select(a.all),
      coll.map(_ => baseJoin.innerJoin(i, i.id === a.itemId)).getOrElse(baseJoin),
      m.mimetype.likes(pdfType) &&? coll.map(cid => i.cid === cid)
    ).build.query[RAttachment].streamWithChunkSize(chunkSize)
  }

  /** Finds pdf attachments without a page count. Other files are not returned, because a
    * page count can only be obtained from pdfs.
    */
  def findAllWithoutPageCount(chunkSize: Int): Stream[ConnectionIO, RAttachment] = {
    val a = RAttachment.as("a")
    val m = RAttachmentMeta.as("m")
    val f = RFileMeta.as("f")
    Select(
      select(a.all),
      from(a)
        .innerJoin(f, f.id === a.fileId)
        .leftJoin(m, a.id === m.id),
      m.pages.isNull && f.mimetype.likes(pdfType)
    ).build.query[RAttachment].streamWithChunkSize(chunkSize)
  }

  /** Finds pdf attachments without a preview image. Other files are not returned, because
    * a preview can only be created from pdfs.
    */
  def findWithoutPreview(
      coll: Option[CollectiveId],
      chunkSize: Int
  ): Stream[ConnectionIO, RAttachment] = {
    val a = RAttachment.as("a")
    val p = RAttachmentPreview.as("p")
    val i = RItem.as("i")
    val m = RFileMeta.as("m")

    val baseJoin =
      from(a)
        .innerJoin(m, m.id === a.fileId)
        .leftJoin(p, p.id === a.id)
    Select(
      select(a.all),
      coll.map(_ => baseJoin.innerJoin(i, i.id === a.itemId)).getOrElse(baseJoin),
      p.id.isNull && m.mimetype.likes(pdfType) &&? coll.map(cid => i.cid === cid)
    ).orderBy(a.created.asc).build.query[RAttachment].streamWithChunkSize(chunkSize)
  }

  def findNonConvertedPdf(
      coll: Option[CollectiveId],
      chunkSize: Int
  ): Stream[ConnectionIO, RAttachment] = {
    val a = RAttachment.as("a")
    val s = RAttachmentSource.as("s")
    val i = RItem.as("i")
    val m = RFileMeta.as("m")

    Select(
      select(a.all),
      from(a)
        .innerJoin(s, s.id === a.id)
        .innerJoin(i, i.id === a.itemId)
        .innerJoin(m, m.id === a.fileId),
      a.fileId === s.fileId &&
        m.mimetype.likes(pdfType) &&?
        coll.map(cid => i.cid === cid)
    ).build.query[RAttachment].streamWithChunkSize(chunkSize)
  }

  def filterAttachments(
      attachments: NonEmptyList[Ident],
      coll: CollectiveId
  ): ConnectionIO[Vector[Ident]] = {
    val a = RAttachment.as("a")
    val i = RItem.as("i")

    Select(
      select(a.id),
      from(a)
        .innerJoin(i, i.id === a.itemId),
      i.cid === coll && a.id.in(attachments)
    ).build.query[Ident].to[Vector]
  }
}
