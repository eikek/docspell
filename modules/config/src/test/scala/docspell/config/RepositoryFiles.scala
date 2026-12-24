/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.config

import java.nio.file.{Files, Path, Paths}

import scala.sys.process._
import scala.util.Try

/** Access to files of the repository that are not part of any module. */
object RepositoryFiles {

  lazy val root: Path =
    Iterator
      .iterate(Paths.get("").toAbsolutePath)(_.getParent)
      .takeWhile(_ != null)
      .find(dir => Files.exists(dir.resolve("nix/modules/joex.nix")))
      .getOrElse(sys.error("Cannot find the root directory of the repository"))

  def path(relative: String): Path = root.resolve(relative)

  /** All files tracked by git or `None` if git is not available. */
  def tracked: Option[List[String]] =
    Try(
      Process(List("git", "-C", root.toString, "ls-files", "-z"))
        .!!(ProcessLogger(_ => ()))
    ).toOption.map(_.split('\u0000').toList.filter(_.nonEmpty))
}
