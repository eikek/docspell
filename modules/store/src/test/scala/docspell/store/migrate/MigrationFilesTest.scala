/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.store.migrate

import java.io.File
import java.nio.file.{Files, Path, Paths}
import java.security.MessageDigest

import scala.sys.process._
import scala.util.Try

import munit.FunSuite

/** Guards the SQL migration files.
  *
  * Released migrations have already been applied to existing databases. Flyway validates
  * their checksums on startup, so changing, renaming or deleting one breaks upgrades for
  * existing installations. New migrations must be added for every supported dbms.
  */
class MigrationFilesTest extends FunSuite {

  private val dbmsNames = List("h2", "mariadb", "postgresql")
  private val folders = List("migration", "fixups")
  private val resourceDir = "modules/store/src/main/resources/db"

  /** Migrations for the postgresql fulltext search index. */
  private val ftsPsqlDir = "modules/fts-psql/src/main/resources/db/psqlfts"

  /** Released migration files that were changed on purpose, mapped to the sha256 of their
    * new content. Adding an entry here requires maintainer approval: existing databases
    * must be able to cope with it (e.g. via the `repair-schema` option).
    */
  private val approvedChanges: Map[String, String] = Map.empty

  /** Migrations that exist only for some dbms, because they fix a dbms-specific problem. */
  private val dbmsSpecific: Set[String] = Set(
    "migration/mariadb/V1.6.1__fix_timestamp_columns.sql",
    "migration/mariadb/V1.7.1__fix_item_date.sql",
    "migration/mariadb/V1.9.2__fix_text_length.sql"
  )

  test("released migrations are not modified, renamed or deleted") {
    val inCI = sys.env.get("CI").exists(_.equalsIgnoreCase("true"))
    val repoRoot = git("rev-parse", "--show-toplevel").map(_.trim)
    val releaseTag = repoRoot.flatMap(root =>
      git("-C", root, "tag", "--list", "v*", "--sort=-v:refname")
        .map(_.linesIterator.map(_.trim).find(_.nonEmpty))
    )

    (repoRoot, releaseTag) match {
      case (Some(root), Some(Some(tag))) =>
        val paths = ftsPsqlDir :: folders.map(f => s"$resourceDir/$f")
        val out = git(
          List(
            "-C",
            root,
            "diff",
            "--no-renames",
            "--name-status",
            "--diff-filter=MDT"
          ) ++
            List(tag, "--") ++ paths: _*
        ).getOrElse(fail(s"Could not diff migrations against $tag"))

        val violations = out.linesIterator
          .map(_.split("\t").toList)
          .collect { case status :: file :: Nil => (status, file) }
          .filterNot { case (status, file) =>
            status != "D" && approvedChanges.get(file).contains(sha256(root, file))
          }
          .map { case (status, file) => describe(status, root, file) }
          .toList

        assert(
          violations.isEmpty,
          s"""Released migrations (as of $tag) must not be changed:
             |${violations.mkString("  ", "\n  ", "")}
             |
             |Add a new migration with a higher version instead. If changing a released
             |migration is really intended, it needs maintainer approval: add the file and
             |its checksum to `approvedChanges` in ${getClass.getSimpleName}.""".stripMargin
        )

      case _ =>
        val reason = "git or a v* release tag is not available"
        if (inCI) fail(s"Cannot check migrations: $reason")
        else assume(false, s"Skipping migration check: $reason")
    }
  }

  test("migrations exist for every dbms") {
    val problems = for {
      folder <- folders
      files = dbmsNames.map(db => db -> listFiles(s"/db/$folder/$db")).toMap
      name <- files.values.flatten.toList.distinct.sorted
      missing = dbmsNames.filterNot(db => files(db).contains(name))
      if missing.nonEmpty
      present = dbmsNames.filterNot(missing.contains)
      if !present.forall(db => dbmsSpecific.contains(s"$folder/$db/$name"))
    } yield s"$folder/$name is missing for: ${missing.mkString(", ")}"

    assert(
      problems.isEmpty,
      s"""Every migration must exist for ${dbmsNames.mkString(", ")}:
         |${problems.mkString("  ", "\n  ", "")}
         |
         |If a migration only fixes a dbms-specific problem, add it to `dbmsSpecific`
         |in ${getClass.getSimpleName}.""".stripMargin
    )
  }

  private def describe(status: String, root: String, file: String): String =
    status match {
      case "D" => s"deleted or renamed: $file"
      case _   => s"modified: $file (sha256 ${sha256(root, file)})"
    }

  private def listFiles(resource: String): Set[String] =
    Option(getClass.getResource(resource))
      .map(url => new File(url.toURI).listFiles().toList.filter(_.isFile).map(_.getName))
      .getOrElse(Nil)
      .toSet

  private def sha256(root: String, file: String): String = {
    val path: Path = Paths.get(root, file)
    if (!Files.exists(path)) ""
    else
      MessageDigest
        .getInstance("SHA-256")
        .digest(Files.readAllBytes(path))
        .map("%02x".format(_))
        .mkString
  }

  private def git(args: String*): Option[String] =
    Try(Process("git" +: args).!!(ProcessLogger(_ => ()))).toOption
}
