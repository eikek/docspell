/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.restserver.routes

import cats.effect.IO

import docspell.backend.ops.OUpload.UploadResult
import docspell.restapi.model.UploadSubmitResult

import munit.CatsEffectSuite
import org.http4s.Status
import org.http4s.circe.CirceEntityDecoder._
import org.http4s.dsl.Http4sDsl

class UploadResponseTest extends CatsEffectSuite {
  private val dsl = new Http4sDsl[IO] {}

  test("a store failure is a server error") {
    val failure = UploadResult.StoreFailure(new Exception("boom"))
    for {
      resp <- UploadRoutes.uploadResponse[IO](failure, dsl)
      body <- resp.as[UploadSubmitResult]
    } yield {
      assertEquals(resp.status, Status.InternalServerError)
      assertEquals(body.success, false)
    }
  }

  test("other results keep status 200") {
    val results = List(
      UploadResult.Success(Nil, Nil),
      UploadResult.NoFiles,
      UploadResult.NoSource,
      UploadResult.NoItem,
      UploadResult.NoCollective
    )
    IO.parTraverseN(2)(results)(UploadRoutes.uploadResponse[IO](_, dsl))
      .map(rs => assertEquals(rs.map(_.status).distinct, List(Status.Ok)))
  }
}
