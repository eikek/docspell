/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.queries

import munit._

class QueryWildcardTest extends FunSuite {

  test("replace prefix") {
    assertEquals("%name", QueryWildcard("*name"))
    assertEquals("%some more", QueryWildcard("*some more"))
  }

  test("replace suffix") {
    assertEquals("name%", QueryWildcard("name*"))
    assertEquals("some other name%", QueryWildcard("some other name*"))
  }

  test("replace both sides") {
    assertEquals("%name%", QueryWildcard("*name*"))
    assertEquals("%some other name%", QueryWildcard("*some other name*"))
  }

  test("escape sql wildcard characters") {
    assertEquals("\\%", QueryWildcard("%"))
    assertEquals("\\_", QueryWildcard("_"))
    assertEquals("100\\% \\_", QueryWildcard("100% _"))
    assertEquals("\\\\", QueryWildcard("\\"))
    assertEquals("%\\%foo\\_%", QueryWildcard("*%foo_*"))
  }

  test("do not use multiple wildcards") {
    assertEquals("%", QueryWildcard("**"))
    assertEquals("%*%", QueryWildcard("***"))
  }
}
