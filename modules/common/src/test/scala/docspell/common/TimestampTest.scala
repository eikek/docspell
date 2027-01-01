/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.common

import java.time.LocalDate

import munit._

class TimestampTest extends FunSuite {

  test("forFilename uses the calendar year around new year") {
    for {
      year <- 2000 to 2040
      date <- List(-4, -3, -2, -1, 0, 1, 2, 3).map(n =>
        LocalDate.of(year, 1, 1).plusDays(n.toLong)
      )
    } assertEquals(
      Timestamp.atUtc(date.atTime(9, 5, 7)).forFilename,
      s"${date}T09-05-07"
    )
  }
}
