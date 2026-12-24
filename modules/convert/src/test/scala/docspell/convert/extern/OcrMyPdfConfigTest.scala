/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.convert.extern

import fs2.io.file.Path

import docspell.common._
import docspell.common.exec.ExternalCommand
import docspell.common.exec.ExternalCommand.{ArgMapping, ArgMatch}

import munit.FunSuite

class OcrMyPdfConfigTest extends FunSuite {

  private def config(args: String*): OcrMyPdfConfig =
    OcrMyPdfConfig(
      enabled = true,
      ExternalCommand("ocrmypdf", args, Duration.seconds(20)),
      Path("target")
    )

  test("text is kept with the default arguments") {
    val cfg = config("-l", "{{lang}}", "--skip-text", "--deskew", "-j", "1")
    assert(!cfg.replacesText(Language.German))
  }

  test("text is replaced when ocr is forced or redone") {
    List("--force-ocr", "-f", "--redo-ocr").foreach { arg =>
      val cfg = config("-l", "{{lang}}", arg)
      assert(cfg.replacesText(Language.German), arg)
      assert(!cfg.copy(enabled = false).replacesText(Language.German), arg)
    }
  }

  test("argument mappings are considered for each language") {
    val mapping = ArgMapping(
      "{{lang}}",
      List(
        ArgMatch("jpn_vert", List("-l", "jpn_vert", "--force-ocr")),
        ArgMatch(".*", List("-l", "{{lang}}", "--skip-text"))
      )
    )
    val cfg = config("{{ocr_lang}}")
    val withMapping = cfg.copy(command =
      cfg.command.copy(argMappings = Map(Ident.unsafe("ocr_lang") -> mapping))
    )
    assert(withMapping.replacesText(Language.JpnVert))
    assert(!withMapping.replacesText(Language.German))
  }
}
