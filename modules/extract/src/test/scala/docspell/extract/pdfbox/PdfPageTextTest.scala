/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.extract.pdfbox

import cats.effect._
import cats.effect.unsafe.implicits.global

import docspell.common.LenientUri
import docspell.extract.internal.Text
import docspell.files.ExampleFiles
import docspell.logging.TestLoggingConfig

import munit._

class PdfPageTextTest extends FunSuite with TestLoggingConfig {

  // Page 1 is digital: Helvetica header plus a table in an embedded simple TrueType
  // font with no /ToUnicode map. Page 2 is an image of a second invoice (no text).
  private val original = ExampleFiles.converted_truetype_no_tounicode_pdf
  // The same file after `ocrmypdf -l deu --skip-text --deskew -j 1` (PDF/A output).
  private val converted = ExampleFiles.converted_truetype_no_tounicode_pdfa_pdf

  private val tableText = List("ADBLUE", "TOTAL NET AMOUNT", "TOTAL TO PAY")
  private val headerText = "TEST-0000001"
  private val ocrText = "TEST-0000002"

  private def pages(file: LenientUri): Vector[Text] =
    PdfboxExtract
      .getPageTexts(file.readURL[IO](8192))
      .unsafeRunSync()
      .fold(throw _, identity)

  test("the converted file has lost the table text of the digital page") {
    val p = pages(converted)
    assertEquals(p.size, 2)
    assert(p(0).value.contains(headerText), p(0).value)
    tableText.foreach(t =>
      assert(!p(0).value.contains(t), s"unexpected '$t' in: ${p(0)}")
    )
    // ocrmypdf has added OCR text to the image page
    assert(p(1).value.contains(ocrText), p(1).value)
  }

  test("the original file has the table text, but no text on the image page") {
    val p = pages(original)
    assertEquals(p.size, 2)
    tableText.foreach(t => assert(p(0).value.contains(t), p(0).value))
    assertEquals(p(1).value, "")
  }

  test("longestPerPage keeps the table text and the OCR text") {
    val txt = PdfPageText
      .longestPerPage(pages(original), pages(converted))
      .map(_.value)
      .getOrElse(fail("expected a result"))
    val (page1, page2) = txt.splitAt(txt.indexOf(ocrText))
    assert(page2.nonEmpty, txt)
    (headerText :: tableText).foreach(t => assert(page1.contains(t), txt))
    assert(page2.contains("TOTAL TO PAY"), txt)
  }

  test("longestPerPage picks the page with more non-whitespace characters") {
    val res = PdfPageText.longestPerPage(
      Vector(Text("a b c d"), Text("x")),
      Vector(Text("abc   \n\n\n"), Text("xyz"))
    )
    assertEquals(res.map(_.value), Some("a b c d\n\nxyz"))
  }

  test("longestPerPage gives up when the page counts differ") {
    assertEquals(PdfPageText.longestPerPage(Vector(Text("a")), Vector.empty), None)
  }
}
