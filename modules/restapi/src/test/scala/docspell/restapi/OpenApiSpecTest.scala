/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.restapi

import java.nio.charset.StandardCharsets

import io.circe.yaml.parser
import munit.FunSuite

class OpenApiSpecTest extends FunSuite {

  test("version info path uses the unversioned api server") {
    val doc = parseSpec("docspell-openapi.yml")
    val paths = doc.hcursor.downField("paths")
    val info = paths.downField("/info/version")

    assert(info.succeeded, "missing /info/version path")
    assertEquals(
      info.downField("servers").downArray.downField("url").as[String].toOption,
      Some("/api")
    )
    assert(paths.downField("/api/info/version").failed)
  }

  private def parseSpec(resource: String) =
    parser.parse(readResource(resource)).fold(e => fail(e.getMessage), identity)

  private def readResource(name: String): String =
    Option(getClass.getResourceAsStream(s"/$name"))
      .map(is => new String(is.readAllBytes(), StandardCharsets.UTF_8))
      .getOrElse(fail(s"missing resource $name"))
}
