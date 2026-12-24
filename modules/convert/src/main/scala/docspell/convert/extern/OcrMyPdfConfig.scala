/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.convert.extern

import fs2.io.file.Path

import docspell.common.Language
import docspell.common.exec.ExternalCommand

case class OcrMyPdfConfig(
    enabled: Boolean,
    command: ExternalCommand,
    workingDir: Path
) {

  private[extern] def commandFor(lang: Language): ExternalCommand.WithVars =
    command.withVars(Map("lang" -> lang.iso3))

  /** Whether existing text in a pdf is replaced by the result of a new OCR run. */
  def replacesText(lang: Language): Boolean =
    enabled && commandFor(lang).resolved.args.values
      .exists(OcrMyPdfConfig.replaceTextArgs)
}

object OcrMyPdfConfig {
  private val replaceTextArgs = Set("--force-ocr", "-f", "--redo-ocr")
}
