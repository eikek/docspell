/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.queries

import java.time.LocalDate

import cats.data.{NonEmptyList => Nel, OptionT}
import cats.effect.Ref
import cats.effect.Sync
import cats.implicits._
import fs2.Stream

import docspell.common.{FileKey, IdRef, _}
import docspell.query.ItemQuery.Expr.ValidItemStates
import docspell.query.{ItemQuery, ItemQueryDsl}
import docspell.store.Store
import docspell.store.fts.RFtsResult
import docspell.store.qb.DSL._
import docspell.store.qb._
import docspell.store.qb.generator.{ItemQueryGenerator, Tables}
import docspell.store.queries.Query.OrderSelect
import docspell.store.records._

import doobie.implicits._
import doobie.{Query => _, _}

object QItem extends FtsSupport {
  private[this] val logger = docspell.logging.getLogger[ConnectionIO]

  private val equip = REquipment.as("e")
  private val org = ROrganization.as("o")
  private val pers0 = RPerson.as("pers0")
  private val pers1 = RPerson.as("pers1")
  private val f = RFolder.as("f")
  private val i = RItem.as("i")
  private val cf = RCustomField.as("cf")
  private val cv = RCustomFieldValue.as("cvf")
  private val a = RAttachment.as("a")
  private val as = RAttachmentSource.as("ras")
  private val m = RAttachmentMeta.as("m")
  private val tag = RTag.as("t")
  private val ti = RTagItem.as("ti")
  private val meta = RFileMeta.as("fmeta")

  private def orderSelect(ftsOpt: Option[RFtsResult.Table]): OrderSelect =
    new OrderSelect {
      val item = i
      val fts = ftsOpt
    }

  private val emptyString: SelectExpr = const("")

  def queryItems(
      q: Query,
      today: LocalDate,
      maxNoteLen: Int,
      batch: Batch,
      ftsTable: Option[RFtsResult.Table]
  ) = {
    val cteFts = ftsTable.map(cteTable)
    val sql =
      findItemsBase(q.fix, today, maxNoteLen, cteFts)
        .changeWhere(c => c && queryCondition(today, q.fix.account.collectiveId, q.cond))
        .joinFtsDetails(i, ftsTable)
        .limit(batch)
        .build

    logger.stream.debug(s"List $batch items: $sql").drain ++
      sql.query[ListItem].stream
  }

  /** Whether the item exists and the user is allowed to see it. */
  def isAccessible(id: Ident, account: AccountInfo): ConnectionIO[Boolean] =
    Select(
      count(i.id).s,
      from(i),
      i.id === id &&
        QFolder.itemAccessCondition(i, account.collectiveId, account.userId)
    ).build.query[Int].unique.map(_ > 0)

  /** Finds the item, if the user is allowed to see it. */
  def findItem(id: Ident, account: AccountInfo): ConnectionIO[Option[ItemData]] = {
    val cq =
      Select(
        select(i.all, org.all, pers0.all, pers1.all, equip.all)
          .append(f.id.s)
          .append(f.name.s),
        from(i)
          .leftJoin(org, org.oid === i.corrOrg)
          .leftJoin(pers0, pers0.pid === i.corrPerson)
          .leftJoin(pers1, pers1.pid === i.concPerson)
          .leftJoin(equip, equip.eid === i.concEquipment)
          .leftJoin(f, f.id === i.folder),
        i.id === id &&
          QFolder.itemAccessCondition(i, account.collectiveId, account.userId)
      ).build

    val q = cq
      .query[
        (
            RItem,
            Option[ROrganization],
            Option[RPerson],
            Option[RPerson],
            Option[REquipment],
            Option[IdRef]
        )
      ]
      .option
    logger.asUnsafe.trace(s"Find item query: $cq")
    val attachs = RAttachment.findByItemWithMeta(id)
    val sources = RAttachmentSource.findByItemWithMeta(id)
    val archives = RAttachmentArchive.findByItemWithMeta(id)
    val tags = RTag.findByItem(id)
    val customfields = findCustomFieldValuesForItem(id)
    val related = findRelatedItems(id, account.collectiveId)

    (for {
      d <- OptionT(q)
      att <- OptionT.liftF(attachs)
      srcs <- OptionT.liftF(sources)
      arch <- OptionT.liftF(archives)
      ts <- OptionT.liftF(tags)
      cfs <- OptionT.liftF(customfields)
      rel <- OptionT.liftF(related)
    } yield ItemData(
      d._1,
      d._2,
      d._3,
      d._4,
      d._5,
      d._6,
      ts,
      att,
      srcs,
      arch,
      cfs,
      rel
    )).value
  }

  def findRelatedItems(
      id: Ident,
      collective: CollectiveId
  ): ConnectionIO[Vector[ListItem]] =
    RItemLink
      .findLinked(collective, id)
      .map(v => Nel.fromList(v.toList))
      .flatMap {
        case None =>
          Vector.empty[ListItem].pure[ConnectionIO]
        case Some(nel) =>
          val expr =
            ItemQuery.Expr.and(ValidItemStates, ItemQueryDsl.Q.itemIdsIn(nel.map(_.id)))
          val account =
            AccountInfo(collective, Ident.unsafe(""), Ident.unsafe(""), Ident.unsafe(""))

          findItemsBase(
            Query.Fix(account, Some(expr), None),
            LocalDate.EPOCH,
            0,
            None
          ).build
            .query[ListItem]
            .to[Vector]
      }

  def findCustomFieldValuesForItem(
      itemId: Ident
  ): ConnectionIO[Vector[ItemFieldValue]] =
    Select(
      select(cf.id, cf.name, cf.label, cf.ftype, cv.value),
      from(cv)
        .innerJoin(cf, cf.id === cv.field),
      cv.itemId === itemId
    ).build.query[ItemFieldValue].to[Vector]

  private def findItemsBase(
      q: Query.Fix,
      today: LocalDate,
      noteMaxLen: Int,
      ftsTable: Option[RFtsResult.Table]
  ): Select.Ordered = {
    val coll = q.account.collectiveId

    Select(
      select(
        i.id.s,
        i.name.s,
        i.state.s,
        coalesce(i.itemDate.s, i.created.s).s,
        i.dueDate.s,
        i.source.s,
        i.incoming.s,
        i.created.s,
        org.oid.s,
        org.name.s,
        pers0.pid.s,
        pers0.name.s,
        pers1.pid.s,
        pers1.name.s,
        equip.eid.s,
        equip.name.s,
        f.id.s,
        f.name.s,
        substring(i.notes.s, 1, noteMaxLen).s,
        ftsTable.map(_.context.s).getOrElse(emptyString),
        q.order
          .map(f => f(orderSelect(ftsTable)).expr)
          .getOrElse(i.created.s)
      ),
      from(i)
        .leftJoin(f, f.id === i.folder && f.collective === coll)
        .leftJoin(pers0, pers0.pid === i.corrPerson && pers0.cid === coll)
        .leftJoin(org, org.oid === i.corrOrg && org.cid === coll)
        .leftJoin(pers1, pers1.pid === i.concPerson && pers1.cid === coll)
        .leftJoin(equip, equip.eid === i.concEquipment && equip.cid === coll),
      where(
        i.cid === coll &&? q.query.map(qs => queryCondFromExpr(today, coll, qs))
          && or(
            i.folder.isNull,
            i.folder.in(
              QFolder.findMemberFolderIds(q.account.collectiveId, q.account.userId)
            )
          )
      )
    ).orderBy(
      q.order
        .map(of => of(orderSelect(ftsTable)))
        .getOrElse(OrderBy.desc(coalesce(i.itemDate.s, i.created.s).s))
    )
  }

  private def findFilesQuery(
      q: Query,
      ftype: DownloadAllType,
      today: LocalDate,
      maxFiles: Int
  ): Select =
    findItemsBase(q.fix, today, 0, None)
      .changeFrom(_.innerJoin(a, a.itemId === i.id).innerJoin(as, a.id === as.id))
      .changeFrom(from =>
        ftype match {
          case DownloadAllType.Converted =>
            from.innerJoin(meta, meta.id === a.fileId)
          case DownloadAllType.Original =>
            from.innerJoin(meta, meta.id === as.fileId)
        }
      )
      .changeWhere(c => c && queryCondition(today, q.fix.account.collectiveId, q.cond))
      .limit(maxFiles)

  def findFiles(
      q: Query,
      ftype: DownloadAllType,
      today: LocalDate,
      maxFiles: Int,
      chunkSize: Int
  ): Stream[ConnectionIO, RFileMeta] = {
    val query = findFilesQuery(q, ftype, today, maxFiles)
      .withSelect(
        meta.all.map(_.s).append(coalesce(i.itemDate.s, i.created.s).s)
      )

    query.build
      .query[RFileMeta]
      .streamWithChunkSize(chunkSize)
  }

  def findFilesDetailed(
      q: Query,
      ftype: DownloadAllType,
      today: LocalDate,
      maxFiles: Int,
      chunkSize: Int
  ): Stream[ConnectionIO, ItemFileMeta] = {
    val fname = ftype match {
      case DownloadAllType.Converted => a.name
      case DownloadAllType.Original  => as.name
    }

    val query = findFilesQuery(q, ftype, today, maxFiles)
      .withSelect(
        combineNel(
          select(
            i.id.s,
            i.name.s,
            i.state.s,
            coalesce(i.itemDate.s, i.created.s).s,
            i.dueDate.s,
            i.source.s,
            i.incoming.s,
            i.created.s,
            org.oid.s,
            org.name.s,
            pers0.pid.s,
            pers0.name.s,
            pers1.pid.s,
            pers1.name.s,
            equip.eid.s,
            equip.name.s,
            f.id.s,
            f.name.s
          ),
          select(fname.s),
          select(meta.all)
        )
      )

    query.build
      .query[ItemFileMeta]
      .streamWithChunkSize(chunkSize)
  }

  def queryCondFromExpr(
      today: LocalDate,
      coll: CollectiveId,
      q: ItemQuery.Expr
  ): Condition =
    queryCondFromExprFor(i, today, coll, q)

  private[queries] def queryCondFromExprFor(
      item: RItem.Table,
      today: LocalDate,
      coll: CollectiveId,
      q: ItemQuery.Expr
  ): Condition = {
    val tables = Tables(item, org, pers0, pers1, equip, f, a, m)
    ItemQueryGenerator.fromExpr(today, tables, coll)(q)
  }

  def queryCondition(
      today: LocalDate,
      coll: CollectiveId,
      cond: Query.QueryCond
  ): Condition =
    queryConditionFor(i, today, coll, cond)

  private[queries] def queryConditionFor(
      item: RItem.Table,
      today: LocalDate,
      coll: CollectiveId,
      cond: Query.QueryCond
  ): Condition =
    cond match {
      case Query.QueryExpr(Some(expr)) =>
        queryCondFromExprFor(item, today, coll, expr)
      case Query.QueryExpr(None) =>
        Condition.unit
    }

  def searchStats(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[SearchSummary] =
    for {
      count <- searchCountSummary(today, ftsTable)(q)
      tags <- searchTagSummary(today, ftsTable)(q)
      cats <- searchTagCategorySummary(today, ftsTable)(q)
      fields <- QItemFieldStats.searchFieldSummary(today, ftsTable)(q)
      folders <- searchFolderSummary(today, ftsTable)(q)
      orgs <- searchCorrOrgSummary(today, ftsTable)(q)
      corrPers <- searchCorrPersonSummary(today, ftsTable)(q)
      concPers <- searchConcPersonSummary(today, ftsTable)(q)
      concEquip <- searchConcEquipSummary(today, ftsTable)(q)
    } yield SearchSummary(
      count,
      tags,
      cats,
      fields,
      folders,
      orgs,
      corrPers,
      concPers,
      concEquip
    )

  def searchStatsGeneral(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[SearchSummary] =
    for {
      folderIds <- QFolder.getMemberFolders(
        q.fix.account.collectiveId,
        q.fix.account.userId
      )
      folderIdsOpt = Some(folderIds)
      count <- searchCountSummary(today, ftsTable, folderIdsOpt)(q)
      tags <- searchTagSummary(today, ftsTable)(q)
      fieldCount <- QItemFieldStats.searchFieldDefinitionCountForQuery(
        q.fix,
        today,
        q.cond,
        ftsTable,
        folderIds,
        count
      )
      orgCount <- searchDistinctOrgCount(today, ftsTable, folderIdsOpt)(q)
      personCount <- searchDistinctPersonCount(today, ftsTable, folderIdsOpt)(q)
      equipCount <- searchDistinctEquipCount(today, ftsTable, folderIdsOpt)(q)
    } yield SearchSummary(
      count = count,
      tags = tags,
      cats = Nil,
      fields = Nil,
      folders = Nil,
      corrOrgs = Nil,
      corrPers = Nil,
      concPers = Nil,
      concEquip = Nil,
      fieldCount = fieldCount.some,
      orgCount = orgCount.some,
      personCount = personCount.some,
      equipCount = equipCount.some
    )

  def searchStatsFields(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[SearchSummary] =
    QItemFieldStats.resolveStatsItemContext(q.fix, today, q.cond, ftsTable).flatMap {
      ctx =>
        val folderIds = Some(ctx.folderIds)
        val coll = q.fix.account.collectiveId
        for {
          count <- searchCountSummary(today, ftsTable, folderIds)(q)
          fields <- QItemFieldStats.searchFieldSummaryFromContext(coll, ctx)
        } yield SearchSummary(
          count = count,
          tags = Nil,
          cats = Nil,
          fields = fields,
          folders = Nil,
          corrOrgs = Nil,
          corrPers = Nil,
          concPers = Nil,
          concEquip = Nil
        )
    }

  private[queries] def statsItemMatchingIdsSelect(
      fix: Query.Fix,
      today: LocalDate,
      cond: Query.QueryCond,
      ftsTable: Option[RFtsResult.Table],
      folderIds: Option[Set[Ident]]
  ): Select =
    statsItemSelect(fix, today, cond, folderIds)
      .joinFtsIdOnly(i, ftsTable)
      .withSelect(Nel.of(i.id.s))

  private[queries] def statsItemMatchCount(
      fix: Query.Fix,
      today: LocalDate,
      cond: Query.QueryCond,
      ftsTable: Option[RFtsResult.Table],
      folderIds: Option[Set[Ident]]
  ): ConnectionIO[Int] =
    statsItemSelect(fix, today, cond, folderIds)
      .joinFtsIdOnly(i, ftsTable)
      .withSelect(Nel.of(count(i.id).as("num")))
      .build
      .query[Int]
      .unique

  private def statsItemFolderConditionFor(
      item: RItem.Table,
      folderIds: Set[Ident]
  ): Condition =
    Nel.fromList(folderIds.toList) match {
      case None =>
        item.folder.isNull
      case Some(nel) =>
        or(item.folder.isNull, item.folder.in(nel))
    }

  private def statsItemWhere(
      fix: Query.Fix,
      today: LocalDate,
      coll: CollectiveId,
      cond: Query.QueryCond,
      folderIds: Option[Set[Ident]]
  ): Condition =
    statsItemWhereFor(i, fix, today, coll, cond, folderIds)

  private[queries] def statsItemWhereFor(
      item: RItem.Table,
      fix: Query.Fix,
      today: LocalDate,
      coll: CollectiveId,
      cond: Query.QueryCond,
      folderIds: Option[Set[Ident]]
  ): Condition = {
    val folderCond = folderIds match {
      case Some(ids) =>
        statsItemFolderConditionFor(item, ids)
      case None =>
        or(
          item.folder.isNull,
          item.folder.in(
            QFolder.findMemberFolderIds(fix.account.collectiveId, fix.account.userId)
          )
        )
    }
    item.cid === coll &&? fix.query.map(qs =>
      queryCondFromExprFor(item, today, coll, qs)
    ) &&
    folderCond &&
    queryConditionFor(item, today, coll, cond)
  }

  private def statsItemSelect(
      fix: Query.Fix,
      today: LocalDate,
      cond: Query.QueryCond,
      folderIds: Option[Set[Ident]]
  ): Select.SimpleSelect =
    Select(
      select(i.id),
      from(i),
      statsItemWhere(fix, today, fix.account.collectiveId, cond, folderIds)
    )

  def searchTagCategorySummary(
      today: LocalDate,
      ftsTable: Option[RFtsResult.Table]
  )(q: Query): ConnectionIO[List[CategoryCount]] = {
    val tagFrom =
      from(ti)
        .innerJoin(tag, tag.tid === ti.tagId)
        .innerJoin(i, i.id === ti.itemId)

    val catCloud =
      findItemsBase(q.fix, today, 0, None).unwrap
        .joinFtsIdOnly(i, ftsTable)
        .withSelect(select(tag.category).append(countDistinct(i.id).as("num")))
        .changeFrom(_.prepend(tagFrom))
        .changeWhere(c => c && queryCondition(today, q.fix.account.collectiveId, q.cond))
        .groupBy(tag.category)
        .build
        .query[CategoryCount]
        .to[List]

    for {
      existing <- catCloud
      allCats <- RTag.listCategories(q.fix.account.collectiveId)
      other = allCats.diff(existing.flatMap(_.category))
    } yield existing ++ other.map(n => CategoryCount(n.some, 0))
  }

  def searchTagSummary(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[List[TagCount]] = {
    val tagFrom =
      from(ti)
        .innerJoin(tag, tag.tid === ti.tagId)
        .innerJoin(i, i.id === ti.itemId)

    val tagCloud =
      findItemsBase(q.fix, today, 0, None).unwrap
        .joinFtsIdOnly(i, ftsTable)
        .withSelect(select(tag.all).append(countDistinct(i.id).as("num")))
        .changeFrom(_.prepend(tagFrom))
        .changeWhere(c => c && queryCondition(today, q.fix.account.collectiveId, q.cond))
        .groupBy(tag.tid)
        .build
        .query[TagCount]
        .to[List]

    // the previous query starts from tags, so items with tag-count=0
    // are not included they are fetched separately
    for {
      existing <- tagCloud
      other <- RTag.findOthers(q.fix.account.collectiveId, existing.map(_.tag.tagId))
    } yield existing ++ other.map(TagCount(_, 0))
  }

  def searchCountSummary(
      today: LocalDate,
      ftsTable: Option[RFtsResult.Table],
      folderIds: Option[Set[Ident]] = None
  )(q: Query): ConnectionIO[Int] =
    statsItemSelect(q.fix, today, q.cond, folderIds)
      .joinFtsIdOnly(i, ftsTable)
      .withSelect(Nel.of(count(i.id).as("num")))
      .build
      .query[Int]
      .unique

  private def searchDistinctOrgCount(
      today: LocalDate,
      ftsTable: Option[RFtsResult.Table],
      folderIds: Option[Set[Ident]]
  )(q: Query): ConnectionIO[Int] =
    statsItemSelect(q.fix, today, q.cond, folderIds)
      .joinFtsIdOnly(i, ftsTable)
      .changeWhere(c => c && i.corrOrg.isNotNull)
      .withSelect(Nel.of(countDistinct(i.corrOrg).as("num")))
      .build
      .query[Int]
      .unique

  private def searchDistinctEquipCount(
      today: LocalDate,
      ftsTable: Option[RFtsResult.Table],
      folderIds: Option[Set[Ident]]
  )(q: Query): ConnectionIO[Int] =
    statsItemSelect(q.fix, today, q.cond, folderIds)
      .joinFtsIdOnly(i, ftsTable)
      .changeWhere(c => c && i.concEquipment.isNotNull)
      .withSelect(Nel.of(countDistinct(i.concEquipment).as("num")))
      .build
      .query[Int]
      .unique

  private def searchDistinctPersonCount(
      today: LocalDate,
      ftsTable: Option[RFtsResult.Table],
      folderIds: Option[Set[Ident]]
  )(q: Query): ConnectionIO[Int] = {
    val where =
      statsItemWhere(q.fix, today, q.fix.account.collectiveId, q.cond, folderIds)
    val corr0: Select =
      Select(select(i.corrPerson), from(i), where && i.corrPerson.isNotNull)
    val conc0: Select =
      Select(select(i.concPerson), from(i), where && i.concPerson.isNotNull)
    val corr =
      if (ftsTable.isDefined) corr0.joinFtsIdOnly(i, ftsTable) else corr0
    val conc =
      if (ftsTable.isDefined) conc0.joinFtsIdOnly(i, ftsTable) else conc0
    val persItem = RItem.as("pers")
    Select(
      select(countDistinct(persItem.corrPerson).as("num")),
      from(union(corr, conc), "pers"),
      Condition.unit
    ).build.query[Int].unique
  }

  def searchCorrOrgSummary(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[List[IdRefCount]] =
    searchIdRefSummary(org.oid, org.name, i.corrOrg, today, ftsTable)(q)

  def searchCorrPersonSummary(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[List[IdRefCount]] =
    searchIdRefSummary(pers0.pid, pers0.name, i.corrPerson, today, ftsTable)(q)

  def searchConcPersonSummary(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[List[IdRefCount]] =
    searchIdRefSummary(pers1.pid, pers1.name, i.concPerson, today, ftsTable)(q)

  def searchConcEquipSummary(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[List[IdRefCount]] =
    searchIdRefSummary(equip.eid, equip.name, i.concEquipment, today, ftsTable)(q)

  private def searchIdRefSummary(
      idCol: Column[Ident],
      nameCol: Column[String],
      fkCol: Column[Ident],
      today: LocalDate,
      ftsTable: Option[RFtsResult.Table]
  )(q: Query): ConnectionIO[List[IdRefCount]] =
    findItemsBase(q.fix, today, 0, None).unwrap
      .joinFtsIdOnly(i, ftsTable)
      .withSelect(select(idCol, nameCol).append(count(idCol).as("num")))
      .changeWhere(c =>
        c && fkCol.isNotNull && queryCondition(today, q.fix.account.collectiveId, q.cond)
      )
      .groupBy(idCol, nameCol)
      .build
      .query[IdRefCount]
      .to[List]

  def searchFolderSummary(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[List[FolderCount]] = {
    val fu = RUser.as("fu")
    findItemsBase(q.fix, today, 0, None).unwrap
      .joinFtsIdOnly(i, ftsTable)
      .withSelect(select(f.id, f.name, f.owner, fu.login).append(count(i.id).as("num")))
      .changeFrom(_.innerJoin(fu, fu.uid === f.owner))
      .changeWhere(c => c && queryCondition(today, q.fix.account.collectiveId, q.cond))
      .groupBy(f.id, f.name, f.owner, fu.login)
      .build
      .query[FolderCount]
      .to[List]
  }

  def searchFieldSummary(today: LocalDate, ftsTable: Option[RFtsResult.Table])(
      q: Query
  ): ConnectionIO[List[FieldStats]] =
    QItemFieldStats.searchFieldSummary(today, ftsTable)(q)

  /** Same as `findItems` but resolves the tags for each item. Note that this is
    * implemented by running an additional query per item.
    */
  def findItemsWithTags(
      collective: CollectiveId,
      search: Stream[ConnectionIO, ListItem]
  ): Stream[ConnectionIO, ListItemWithTags] = {
    def findTag(
        cache: Ref[ConnectionIO, Map[Ident, RTag]],
        tagItem: RTagItem
    ): ConnectionIO[Option[RTag]] =
      for {
        cc <- cache.get
        fromCache = cc.get(tagItem.tagId)
        orFromDB <-
          if (fromCache.isDefined) fromCache.pure[ConnectionIO]
          else RTag.findById(tagItem.tagId)
        _ <-
          if (fromCache.isDefined) ().pure[ConnectionIO]
          else
            orFromDB match {
              case Some(t) => cache.update(tmap => tmap.updated(t.tagId, t))
              case None    => ().pure[ConnectionIO]
            }
      } yield orFromDB

    for {
      resolvedTags <- Stream.eval(Ref.of[ConnectionIO, Map[Ident, RTag]](Map.empty))
      item <- search
      tagItems <- Stream.eval(RTagItem.findByItem(item.id))
      tags <- Stream.eval(tagItems.traverse(ti => findTag(resolvedTags, ti)))
      attachs <- Stream.eval(findAttachmentLight(item.id))
      ftags = tags.flatten.filter(t => t.collective == collective)
      cfields <- Stream.eval(findCustomFieldValuesForItem(item.id))
      related <- Stream.eval(RItemLink.findLinked(collective, item.id))
    } yield ListItemWithTags(
      item,
      RTag.sort(ftags.toList),
      attachs.sortBy(_.position),
      cfields.toList,
      related.toList
    )
  }

  private def findAttachmentLight(item: Ident): ConnectionIO[List[AttachmentLight]] =
    Select(
      select(a.id, a.position, a.name, m.pages),
      from(a)
        .leftJoin(m, m.id === a.id),
      a.itemId === item
    ).build.query[AttachmentLight].to[List]

  def delete[F[_]: Sync](
      store: Store[F]
  )(itemId: Ident, collective: CollectiveId): F[Int] =
    for {
      rn <- QAttachment.deleteItemAttachments(store)(itemId, collective)
      tn <- store.transact(RTagItem.deleteItemTags(itemId))
      mn <- store.transact(RSentMail.deleteByItem(itemId))
      cf <- store.transact(RCustomFieldValue.deleteByItem(itemId))
      im <- store.transact(RItemProposal.deleteByItem(itemId))
      n <- store.transact(RItem.deleteByIdAndCollective(itemId, collective))
    } yield tn + rn + n + mn + cf + im

  private def findByFileIdsQuery(
      fileMetaIds: Nel[FileKey],
      states: Option[Nel[ItemState]]
  ): Select.SimpleSelect = {
    val i = RItem.as("i")
    val a = RAttachment.as("a")
    val s = RAttachmentSource.as("s")
    val r = RAttachmentArchive.as("r")

    Select(
      select(i.all),
      from(i)
        .innerJoin(a, a.itemId === i.id)
        .innerJoin(s, s.id === a.id)
        .leftJoin(r, r.id === a.id),
      (a.fileId.in(fileMetaIds) ||
        s.fileId.in(fileMetaIds) ||
        r.fileId.in(fileMetaIds)) &&? states.map(nel => i.state.in(nel))
    ).distinct
  }

  def findOneByFileIds(fileMetaIds: Seq[FileKey]): ConnectionIO[Option[RItem]] =
    Nel.fromList(fileMetaIds.toList) match {
      case Some(nel) =>
        findByFileIdsQuery(nel, None).limit(1).build.query[RItem].option
      case None =>
        (None: Option[RItem]).pure[ConnectionIO]
    }

  def findByFileIds(
      fileMetaIds: Seq[FileKey],
      states: Nel[ItemState]
  ): ConnectionIO[Vector[RItem]] =
    Nel.fromList(fileMetaIds.toList) match {
      case Some(nel) =>
        findByFileIdsQuery(nel, states.some).build.query[RItem].to[Vector]
      case None =>
        Vector.empty[RItem].pure[ConnectionIO]
    }

  def findByChecksum(
      checksum: String,
      collective: CollectiveId,
      excludeFileMeta: Set[FileKey]
  ): ConnectionIO[Vector[RItem]] = {
    val qq = findByChecksumQuery(checksum, collective, excludeFileMeta).build
    logger.debug(s"FindByChecksum: $qq") *>
      qq.query[RItem].to[Vector]
  }

  def findByChecksumQuery(
      checksum: String,
      collective: CollectiveId,
      excludeFileMeta: Set[FileKey]
  ): Select = {
    val m1 = RFileMeta.as("m1")
    val m2 = RFileMeta.as("m2")
    val m3 = RFileMeta.as("m3")
    val i = RItem.as("i")
    val a = RAttachment.as("a")
    val s = RAttachmentSource.as("s")
    val r = RAttachmentArchive.as("r")
    val fms = Nel.of(m1, m2, m3)
    Select(
      select(i.all),
      from(i)
        .innerJoin(a, a.itemId === i.id)
        .innerJoin(s, s.id === a.id)
        .innerJoin(m1, m1.id === a.fileId)
        .innerJoin(m2, m2.id === s.fileId)
        .leftJoin(r, r.id === a.id)
        .leftJoin(m3, m3.id === r.fileId),
      where(
        i.cid === collective &&
          i.state.in(ItemState.validStates) &&
          Condition.Or(fms.map(m => m.checksum ==== checksum)) &&?
          Nel
            .fromList(excludeFileMeta.toList)
            .map(excl => Condition.And(fms.map(m => m.id.isNull || m.id.notIn(excl))))
      )
    ).distinct
  }

  final case class NameAndNotes(
      id: Ident,
      collective: CollectiveId,
      folder: Option[Ident],
      name: String,
      notes: Option[String],
      language: Language
  )
  def allNameAndNotes(
      coll: Option[CollectiveId],
      itemIds: Option[Nel[Ident]],
      chunkSize: Int
  ): Stream[ConnectionIO, NameAndNotes] = {
    val i = RItem.as("i")
    val c = RCollective.as("c")

    Select(
      select(i.id, i.cid, i.folder, i.name, i.notes, c.language),
      from(i).innerJoin(c, c.id === i.cid)
    ).where(
      i.state.in(ItemState.validStates) &&?
        itemIds.map(ids => i.id.in(ids)) &&?
        coll.map(cid => i.cid === cid)
    ).build
      .query[NameAndNotes]
      .streamWithChunkSize(chunkSize)
  }

  def findAllNewesFirst(
      collective: CollectiveId,
      chunkSize: Int,
      limit: Batch
  ): Stream[ConnectionIO, Ident] = {
    val i = RItem.as("i")
    Select(i.id.s, from(i), i.cid === collective && i.state === ItemState.confirmed)
      .orderBy(i.created.desc)
      .limit(limit)
      .build
      .query[Ident]
      .streamWithChunkSize(chunkSize)
  }

  def resolveTextAndTag(
      collective: CollectiveId,
      itemId: Ident,
      tagCategory: String,
      maxLen: Int,
      pageSep: String
  ): ConnectionIO[TextAndTag] = {
    val tags = TableDef("tags").as("tt")
    val tagsItem = Column[Ident]("itemid", tags)
    val tagsTid = Column[Ident]("tid", tags)
    val tagsName = Column[String]("tname", tags)

    readTextAndTag(collective, itemId, pageSep) {
      withCte(
        tags -> Select(
          select(ti.itemId.as(tagsItem), tag.tid.as(tagsTid), tag.name.as(tagsName)),
          from(ti)
            .innerJoin(tag, tag.tid === ti.tagId),
          ti.itemId === itemId && tag.category === tagCategory
        )
      )(
        Select(
          select(contentMax(maxLen), tagsTid.s, tagsName.s),
          from(i)
            .innerJoin(a, a.itemId === i.id)
            .innerJoin(m, a.id === m.id)
            .leftJoin(tags, tagsItem === i.id),
          i.id === itemId && i.cid === collective && m.content.isNotNull && m.content <> ""
        )
      )
    }
  }

  def resolveTextAndCorrOrg(
      collective: CollectiveId,
      itemId: Ident,
      maxLen: Int,
      pageSep: String
  ): ConnectionIO[TextAndTag] =
    readTextAndTag(collective, itemId, pageSep) {
      Select(
        select(contentMax(maxLen), org.oid.s, org.name.s),
        from(i)
          .innerJoin(a, a.itemId === i.id)
          .innerJoin(m, m.id === a.id)
          .leftJoin(org, org.oid === i.corrOrg),
        i.id === itemId && m.content.isNotNull && m.content <> ""
      )
    }

  def resolveTextAndCorrPerson(
      collective: CollectiveId,
      itemId: Ident,
      maxLen: Int,
      pageSep: String
  ): ConnectionIO[TextAndTag] =
    readTextAndTag(collective, itemId, pageSep) {
      Select(
        select(contentMax(maxLen), pers0.pid.s, pers0.name.s),
        from(i)
          .innerJoin(a, a.itemId === i.id)
          .innerJoin(m, m.id === a.id)
          .leftJoin(pers0, pers0.pid === i.corrPerson),
        i.id === itemId && m.content.isNotNull && m.content <> ""
      )
    }

  def resolveTextAndConcPerson(
      collective: CollectiveId,
      itemId: Ident,
      maxLen: Int,
      pageSep: String
  ): ConnectionIO[TextAndTag] =
    readTextAndTag(collective, itemId, pageSep) {
      Select(
        select(contentMax(maxLen), pers0.pid.s, pers0.name.s),
        from(i)
          .innerJoin(a, a.itemId === i.id)
          .innerJoin(m, m.id === a.id)
          .leftJoin(pers0, pers0.pid === i.concPerson),
        i.id === itemId && m.content.isNotNull && m.content <> ""
      )
    }

  def resolveTextAndConcEquip(
      collective: CollectiveId,
      itemId: Ident,
      maxLen: Int,
      pageSep: String
  ): ConnectionIO[TextAndTag] =
    readTextAndTag(collective, itemId, pageSep) {
      Select(
        select(contentMax(maxLen), equip.eid.s, equip.name.s),
        from(i)
          .innerJoin(a, a.itemId === i.id)
          .innerJoin(m, m.id === a.id)
          .leftJoin(equip, equip.eid === i.concEquipment),
        i.id === itemId && m.content.isNotNull && m.content <> ""
      )
    }

  private def contentMax(maxLen: Int): SelectExpr =
    if (maxLen <= 0) {
      logger.asUnsafe.debug("Max text length limit disabled")
      m.content.s
    } else substring(m.content.s, 0, maxLen).s

  private def readTextAndTag(collective: CollectiveId, itemId: Ident, pageSep: String)(
      q: Select
  ): ConnectionIO[TextAndTag] =
    for {
      _ <- logger.trace(
        s"query: $q  (${itemId.id}, ${collective.value})"
      )
      texts <- q.build.query[(String, Option[TextAndTag.TagName])].to[List]
      _ <- logger.trace(
        s"Got ${texts.size} text and tag entries for item ${itemId.id}"
      )
      tag = texts.headOption.flatMap(_._2)
      txt = texts.map(_._1).mkString(pageSep)
    } yield TextAndTag(itemId, txt, tag)

  /** Gets the language of the first attachment of the given item. */
  def getItemLanguage(itemId: Ident): ConnectionIO[List[Language]] =
    Select(
      select(m.language),
      from(m)
        .innerJoin(a, a.id === m.id)
        .innerJoin(i, i.id === a.itemId),
      i.id === itemId
    ).orderBy(a.position.asc).build.query[Language].to[List]
}
