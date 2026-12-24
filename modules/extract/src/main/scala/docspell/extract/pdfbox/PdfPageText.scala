/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.extract.pdfbox

import docspell.extract.internal.Text

/** Joins the page texts of an original PDF and of a converted copy of it.
  *
  * A conversion (for example ocrmypdf's PDF/A output) can make the text of digital pages
  * unreadable for pdfbox, while it adds OCR text to image-only pages. Taking the longer
  * text of each page keeps both.
  */
object PdfPageText {

  /** For each page, takes the text of `original` or of `converted`, whichever has more
    * non-whitespace characters. Returns `None` if the page counts differ.
    */
  def longestPerPage(original: Vector[Text], converted: Vector[Text]): Option[Text] =
    if (original.size != converted.size) None
    else
      Some(
        Text(
          original
            .zip(converted)
            .map { case (o, c) => if (charCount(o) > charCount(c)) o else c }
            .map(_.value)
            .filter(_.nonEmpty)
            .mkString("\n\n")
        )
      )

  /** Number of non-whitespace characters, so that layout differences do not count. */
  def charCount(text: Text): Int =
    text.value.count(c => !Character.isWhitespace(c))
}
