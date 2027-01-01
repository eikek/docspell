/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.restserver.routes

import cats.effect._
import cats.implicits._
import fs2.Stream

import munit._
import org.http4s._
import org.http4s.multipart._

class UploadRoutesTest extends CatsEffectSuite {

  def uploadRequest(files: Seq[String]): Request[IO] = {
    val boundary = Boundary("upload-test")
    val parts = files.zipWithIndex.map { case (content, n) =>
      Part.fileData[IO](
        "file",
        s"$n.txt",
        Stream.emit(content).through(fs2.text.utf8.encode)
      )
    }
    val multipart = Multipart(parts.toVector, boundary)
    Request[IO](Method.POST)
      .withEntity(multipart)(EntityEncoder.multipartEncoder[IO])
      .withHeaders(multipart.headers)
  }

  def readFiles(multipart: Resource[IO, Multipart[IO]]) =
    multipart.use(_.parts.traverse(p => p.bodyText.compile.string.map(p.filename -> _)))

  def expected(files: Seq[String]): Vector[(Option[String], String)] =
    files.zipWithIndex.map { case (content, n) => s"$n.txt".some -> content }.toVector

  test("read all files of a request with more than 50 files") {
    val files = List.tabulate(120)(n => s"content $n")
    readFiles(UploadRoutes.decodeMultipart(uploadRequest(files)))
      .assertEquals(expected(files))
  }

  test("read all files when they don't fit into memory") {
    val files = List.tabulate(60)(n => s"$n-" * 100000)
    readFiles(UploadRoutes.decodeMultipart(uploadRequest(files)))
      .assertEquals(expected(files))
  }

  test("fail if there are too many files") {
    val req = uploadRequest(List.fill(61)("a"))
    readFiles(UploadRoutes.decodeMultipart(req, maxParts = 60))
      .intercept[MalformedMessageBodyFailure]
  }
}
