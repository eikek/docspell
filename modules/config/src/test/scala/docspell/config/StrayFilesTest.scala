/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.config

import munit.FunSuite

/** Finds files that were committed by accident, like screenshots or logs that prove that
  * a change works. These belong into the pull request, not into the repository.
  */
class StrayFilesTest extends FunSuite {

  test("no screenshots, recordings or logs outside of their folders") {
    RepositoryFiles.tracked match {
      case Some(files) =>
        val stray = files.filter(StrayFilesTest.isStray)
        assert(
          stray.isEmpty,
          s"""These files look like proof for a change or leftovers:
             |${stray.sorted.mkString("  ", "\n  ", "")}
             |
             |Remove them and attach them to the pull request instead. If a file is needed,
             |move it to where the website or module keeps such files, or add its folder to
             |`mediaFolders` in ${getClass.getSimpleName}.""".stripMargin
        )

      case None =>
        val inCI = sys.env.get("CI").exists(_.equalsIgnoreCase("true"))
        if (inCI) fail("Cannot check for stray files: git is not available")
        else assume(false, "Skipping check for stray files: git is not available")
    }
  }

  test("tell stray files from regular ones") {
    val stray = List(
      "docs/pr-evidence/pr1-proof.png",
      "docs/pr-evidence/pr1-snippet.txt",
      ".github/e2e-screenshots/queue.PNG",
      "modules/joex/pr-evidence/output.txt",
      "screenshot.png",
      "sbt.log"
    )
    val regular = List(
      "artwork/logo-48.png",
      "modules/files/src/test/resources/camera/letter-en.png",
      "website/site/static/screenshots/mobile/one.png",
      "tools/webextension/icons/logo-48.png",
      "website/site/content/docs/install/docker.md",
      "README.md"
    )
    assertEquals(stray.filterNot(StrayFilesTest.isStray), Nil)
    assertEquals(regular.filter(StrayFilesTest.isStray), Nil)
  }
}

object StrayFilesTest {
  private val mediaFolders =
    List(
      """artwork/.*""",
      """modules/[^/]+/src/.*""",
      """tools/webextension/icons/.*""",
      """website/site/.*"""
    ).map(_.r)

  private val mediaFile =
    """(?i).*\.(png|jpe?g|gif|webp|bmp|mp4|webm|mov|log|har)""".r

  private val proofFolder =
    """(?i)(.*/)?(pr|e2e|test)[-_](evidence|proofs?|screenshots?)/.*""".r

  def isStray(file: String): Boolean =
    proofFolder.matches(file) ||
      (mediaFile.matches(file) && !mediaFolders.exists(_.matches(file)))
}
