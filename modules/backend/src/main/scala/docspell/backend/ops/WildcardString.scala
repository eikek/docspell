/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.ops

import docspell.store.queries.QueryWildcard

final class WildcardString private (str: String) {

  def both: Option[String] =
    if (str.startsWith("\"") && str.endsWith("\"")) Some(str.drop(1).dropRight(1))
    else if (str.startsWith("*") || str.endsWith("*")) Some(QueryWildcard(str))
    else if (str.trim == "") None
    else Some(QueryWildcard(s"*$str*"))

}
object WildcardString {

  def apply(in: String): WildcardString =
    new WildcardString(in.trim)

}
