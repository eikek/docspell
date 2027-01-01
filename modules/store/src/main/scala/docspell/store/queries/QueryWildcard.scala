/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.queries

object QueryWildcard {

  def lower(s: String): String =
    apply(s.toLowerCase)

  def apply(value: String): String = {
    def escapeLike(n: String) =
      n.flatMap {
        case '\\' => "\\\\"
        case '%'  => "\\%"
        case '_'  => "\\_"
        case c    => c.toString
      }

    def prefix(n: String) =
      if (n.startsWith("*")) s"%${n.substring(1)}"
      else n

    def suffix(n: String) =
      if (n.endsWith("*")) s"${n.dropRight(1)}%"
      else n

    val res = prefix(suffix(escapeLike(value)))
    if (res == "%%") "%"
    else res
  }

  def atEnd(s: String): String =
    if (s.endsWith("*")) s"${s.dropRight(1)}%"
    else s

  def addAtEnd(s: String): String =
    if (s.endsWith("*")) atEnd(s)
    else s"$s%"
}
