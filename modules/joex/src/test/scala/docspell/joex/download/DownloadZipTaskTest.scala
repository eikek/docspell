/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.joex.download

import java.time.LocalDate

import docspell.common._
import docspell.store.queries.ItemFileMeta
import docspell.store.records.RFileMeta

import munit._
import scodec.bits.ByteVector

class DownloadZipTaskTest extends FunSuite {

  test("use the calendar year for the folder of a file") {
    assertEquals(entry(LocalDate.of(2025, 12, 28)), "2025-12/letter.pdf")
    assertEquals(entry(LocalDate.of(2025, 12, 31)), "2025-12/letter.pdf")
    assertEquals(entry(LocalDate.of(2026, 1, 1)), "2026-01/letter.pdf")
    assertEquals(entry(LocalDate.of(2026, 12, 31)), "2026-12/letter.pdf")
    assertEquals(entry(LocalDate.of(2027, 1, 1)), "2027-01/letter.pdf")
  }

  test("add a folder for the correspondent") {
    val org = IdRef(Ident.unsafe("org1"), "Bank A/B")
    assertEquals(
      entry(LocalDate.of(2025, 12, 31), Some(org)),
      "2025-12/Bank A_B/letter.pdf"
    )
  }

  private def entry(date: LocalDate, org: Option[IdRef] = None): String = {
    val ts = Timestamp.atUtc(date.atTime(12, 0))
    val fileKey =
      FileKey(CollectiveId(1), FileCategory.AttachmentConvert, Ident.unsafe("file1"))

    DownloadZipTask.entryName(
      ItemFileMeta(
        id = Ident.unsafe("item1"),
        name = "letter",
        state = ItemState.Confirmed,
        date = ts,
        dueDate = None,
        source = "webapp",
        direction = Direction.Incoming,
        created = ts,
        corrOrg = org,
        corrPerson = None,
        concPerson = None,
        concEquip = None,
        folder = None,
        fileName = Some("letter.pdf"),
        fileMeta = RFileMeta(fileKey, ts, MimeType.pdf, ByteSize(1L), ByteVector.empty)
      )
    )
  }
}
