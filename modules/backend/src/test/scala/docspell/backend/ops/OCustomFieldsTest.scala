/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.ops

import cats.effect._

import docspell.backend.ops.OCustomFields.CustomFieldOrder
import docspell.common._
import docspell.store.records.{RCollective, RCustomField}
import docspell.store.{DatabaseTest, Store}

class OCustomFieldsTest extends DatabaseTest {

  override def munitFixtures = h2Memory

  test("findAll applies wildcard query to current collective fields") {
    val store = h2Store()
    OCustomFields[IO](store).use { fields =>
      for {
        cid <- prepareCollective(store)
        field = RCustomField(
          Ident.unsafe("field-asn"),
          Ident.unsafe("asn"),
          Some("ASN"),
          cid,
          CustomFieldType.Text,
          Timestamp.Epoch
        )
        _ <- store.transact(RCustomField.insert(field))
        res <- fields.findAll(cid, Some("asn"), CustomFieldOrder.NameAsc)
      } yield {
        assertEquals(res.map(_.field.id), Vector(field.id))
        assertEquals(res.map(_.usageCount), Vector(0))
      }
    }
  }

  private def prepareCollective(store: Store[IO]): IO[CollectiveId] =
    store.transact(
      RCollective.insert(
        RCollective(
          CollectiveId.unknown,
          Ident.unsafe("test-coll"),
          CollectiveState.Active,
          Language.English,
          integrationEnabled = true,
          Timestamp.Epoch
        )
      )
    )
}
