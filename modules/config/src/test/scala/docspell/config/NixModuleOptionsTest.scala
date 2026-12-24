/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.config

import java.nio.charset.StandardCharsets
import java.nio.file.{Files, Path}

import scala.jdk.CollectionConverters._

import com.typesafe.config.{Config => TypesafeConfig, _}
import munit.FunSuite

/** Checks that every setting in a `reference.conf` has an option in the NixOS module.
  *
  * The NixOS modules repeat all settings and their defaults. A setting that is only added
  * to `reference.conf` can't be used there, except via `extraConfig`. This only looks at
  * names, it can't tell whether a default value differs.
  */
class NixModuleOptionsTest extends FunSuite {

  /** Settings that had no option when this test was added. Add the option instead of
    * extending these lists, unless a setting makes no sense on NixOS.
    */
  private val joexKnownMissing = Set(
    "convert.decrypt-pdf.enabled",
    "convert.decrypt-pdf.passwords",
    "convert.ocrmypdf.command.arg-mappings.ocr_lang.mappings",
    "convert.ocrmypdf.command.arg-mappings.ocr_lang.value",
    "convert.tesseract.command.arg-mappings.tesseract_lang.mappings",
    "convert.tesseract.command.arg-mappings.tesseract_lang.value",
    "database-schema.repair-schema",
    "database-schema.run-fixup-migrations",
    "database-schema.run-main-migrations",
    "files.default-store",
    "files.stores.database.enabled",
    "files.stores.database.type",
    "files.stores.filesystem.directory",
    "files.stores.filesystem.enabled",
    "files.stores.filesystem.type",
    "files.stores.minio.access-key",
    "files.stores.minio.bucket",
    "files.stores.minio.enabled",
    "files.stores.minio.endpoint",
    "files.stores.minio.region",
    "files.stores.minio.secret-key",
    "files.stores.minio.type",
    "full-text-search.postgresql.jdbc.maximum-pool-size",
    "house-keeping.integrity-check.enabled",
    "jdbc.maximum-pool-size",
    "periodic-scheduler.name",
    "scheduler.name"
  )
  private val restserverKnownMissing = Set(
    "backend.database-schema.repair-schema",
    "backend.database-schema.run-fixup-migrations",
    "backend.database-schema.run-main-migrations",
    "backend.files.default-store",
    "backend.files.stores.database.enabled",
    "backend.files.stores.database.type",
    "backend.files.stores.filesystem.directory",
    "backend.files.stores.filesystem.enabled",
    "backend.files.stores.filesystem.type",
    "backend.files.stores.minio.access-key",
    "backend.files.stores.minio.bucket",
    "backend.files.stores.minio.enabled",
    "backend.files.stores.minio.endpoint",
    "backend.files.stores.minio.region",
    "backend.files.stores.minio.secret-key",
    "backend.files.stores.minio.type",
    "backend.jdbc.maximum-pool-size",
    "full-text-search.postgresql.jdbc.maximum-pool-size",
    "oidc-auto-redirect"
  )

  test("joex: settings in reference.conf exist in the nixos module") {
    check("joex", "docspell.joex", "joex.nix", joexKnownMissing)
  }

  test("restserver: settings in reference.conf exist in the nixos module") {
    check("restserver", "docspell.server", "server.nix", restserverKnownMissing)
  }

  test("find options in nix code") {
    val nix =
      """options = {
        |  services.example = {
        |    # not = mkOption {
        |    one = mkOption {
        |      type = types.str;
        |      default = "}${pkgs.foo}/bin";
        |      description = ''
        |        it's a brace } and an ''${escaped} one
        |        fake = mkOption {
        |      '';
        |    };
        |    two = mkOption {
        |      type = types.submodule {
        |        options = {
        |          three-a = mkOption {default = {};};
        |        };
        |      };
        |    };
        |  };
        |};""".stripMargin
    assertEquals(NixModuleOptionsTest.optionPaths(nix), Set("one", "two", "two.three-a"))
  }

  private def check(
      module: String,
      root: String,
      nixFile: String,
      knownMissing: Set[String]
  ): Unit = {
    val confFile =
      RepositoryFiles.path(s"modules/$module/src/main/resources/reference.conf")
    val nixPath = RepositoryFiles.path(s"nix/modules/$nixFile")
    val options = NixModuleOptionsTest.optionPaths(read(nixPath))
    val settings = NixModuleOptionsTest.settingPaths(
      ConfigFactory.parseFile(confFile.toFile),
      root
    )
    assert(options.nonEmpty, s"No options found in $nixPath")
    assert(settings.nonEmpty, s"No settings found in $confFile")

    val missing = settings.filterNot(NixModuleOptionsTest.isCovered(options))
    val unexpected = missing -- knownMissing
    assert(
      unexpected.isEmpty,
      s"""These settings from modules/$module/src/main/resources/reference.conf have no
         |option in nix/modules/$nixFile:
         |${unexpected.toList.sorted.mkString("  ", "\n  ", "")}
         |
         |Add an option and its default there. Also check that the defaults of settings
         |you changed are the same in both files.""".stripMargin
    )

    val outdated = knownMissing -- missing
    assert(
      outdated.isEmpty,
      s"""These settings are not missing in nix/modules/$nixFile anymore. Remove them from
         |the list in ${getClass.getSimpleName}:
         |${outdated.toList.sorted.mkString("  ", "\n  ", "")}""".stripMargin
    )
  }

  private def read(file: Path): String =
    new String(Files.readAllBytes(file), StandardCharsets.UTF_8)
}

object NixModuleOptionsTest {
  private val optionStart = """(?s).*?([A-Za-z0-9_-]+)\s*=\s*mkOption\s*$""".r

  /** The paths of all settings below `root`. Lists and empty objects are not looked into. */
  def settingPaths(cfg: TypesafeConfig, root: String): Set[String] = {
    def loop(path: List[String], value: ConfigValue): Set[String] =
      value match {
        case obj: ConfigObject if !obj.isEmpty =>
          obj.asScala.toSet.flatMap { (e: (String, ConfigValue)) =>
            loop(path :+ e._1, e._2)
          }
        case _ => Set(path.mkString("."))
      }

    val resolved = cfg
      .withFallback(ConfigFactory.systemProperties())
      .resolve(ConfigResolveOptions.defaults().setAllowUnresolved(true))
    loop(Nil, resolved.getObject(root))
  }

  /** The paths of all `name = mkOption {…}` definitions, nested ones include the names of
    * the options they are defined in.
    */
  def optionPaths(nix: String): Set[String] = {
    val found = Set.newBuilder[String]
    var open = List.empty[Option[String]]
    // code since the last bracket or semicolon, without strings and comments
    val code = new StringBuilder
    var i = 0

    def skipTo(end: String, from: Int): Int =
      nix.indexOf(end, from) match {
        case -1 => nix.length
        case n  => n + end.length
      }

    while (i < nix.length)
      if (nix.startsWith("#", i)) i = skipTo("\n", i)
      else if (nix.startsWith("/*", i)) i = skipTo("*/", i + 2)
      else if (nix.startsWith("''", i)) {
        i = skipTo("''", i + 2)
        // `''$`, `'''` and `''\` are escapes and don't end the string
        while (i < nix.length && "$'\\".indexOf(nix.charAt(i).toInt) >= 0)
          i = skipTo("''", i + 1)
      } else if (nix.charAt(i) == '"') {
        i += 1
        while (i < nix.length && nix.charAt(i) != '"')
          i += (if (nix.charAt(i) == '\\') 2 else 1)
        i += 1
      } else {
        nix.charAt(i) match {
          case '{' =>
            val name = code.toString match {
              case optionStart(n) => Some(n)
              case _              => None
            }
            open = name :: open
            if (name.isDefined) found += open.reverse.flatten.mkString(".")
            code.clear()
          case '}' =>
            open = open.drop(1)
            code.clear()
          case ';' =>
            code.clear()
          case c =>
            code.append(c)
        }
        i += 1
      }

    found.result()
  }

  /** Whether there is an option for the setting, or one that takes any value for a parent
    * of it, like `logging.levels`.
    */
  def isCovered(options: Set[String])(setting: String): Boolean = {
    val hasNested = options.flatMap(parents)
    options.contains(setting) ||
    parents(setting).exists(p => options.contains(p) && !hasNested.contains(p))
  }

  private def parents(path: String): List[String] =
    path.split('.').toList.inits.drop(1).filter(_.nonEmpty).map(_.mkString(".")).toList
}
