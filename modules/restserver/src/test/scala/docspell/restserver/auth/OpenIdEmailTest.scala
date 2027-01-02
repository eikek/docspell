/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.restserver.auth

import cats.effect._

import docspell.backend.BackendApp
import docspell.backend.BackendCommands.EventContext
import docspell.backend.auth.Login
import docspell.backend.signup._
import docspell.common._
import docspell.restserver.auth.OpenId.UserInfo.Extractor
import docspell.restserver.{Config, ConfigFile}

import io.circe.Json
import munit.CatsEffectSuite
import org.http4s._

class OpenIdEmailTest extends CatsEffectSuite {

  test("new external account receives email claim") {
    val email = "alice@example.org"
    val userInfo = Json.obj(
      "docspell_collective" -> Json.fromString("acme"),
      "preferred_username" -> Json.fromString("alice"),
      "email" -> Json.fromString(email),
      "email_verified" -> Json.fromBoolean(true)
    )

    for {
      base <- ConfigFile.loadConfig[IO](Nil)
      provider = base.openid.head.provider
      cfg = base.copy(
        baseUrl = LenientUri.unsafe("https://example.org"),
        openid = List(
          Config.OpenIdConfig(
            enabled = true,
            display = "Test",
            collectiveKey = Extractor.Lookup("docspell_collective"),
            userKey = "preferred_username",
            provider = provider
          )
        )
      )
      captured <- Ref.of[IO, Option[ExternalAccount]](None)
      signup = new OSignup[IO] {
        def register(c: docspell.backend.signup.Config)(
            data: docspell.backend.signup.RegisterData
        ): IO[SignupResult] = IO.raiseError(new Exception("not used"))
        def setupExternal(data: ExternalAccount): IO[SignupResult] =
          captured.set(Some(data)).as(SignupResult.Success)
        def newInvite(c: docspell.backend.signup.Config)(
            password: Password
        ): IO[NewInviteResult] = IO.raiseError(new Exception("not used"))
      }
      login = new Login[IO] {
        def loginExternal(c: Login.Config)(accountId: AccountId): IO[Login.Result] =
          IO.pure(Login.Result.InvalidAuth)
        def loginSession(c: Login.Config)(sessionKey: String): IO[Login.Result] =
          IO.raiseError(new Exception("not used"))
        def loginUserPass(c: Login.Config)(up: Login.UserPass): IO[Login.Result] =
          IO.raiseError(new Exception("not used"))
        def loginSecondFactor(c: Login.Config)(
            sf: Login.SecondFactor
        ): IO[Login.Result] = IO.raiseError(new Exception("not used"))
        def loginRememberMe(c: Login.Config)(token: String): IO[Login.Result] =
          IO.raiseError(new Exception("not used"))
        def loginSessionOrRememberMe(c: Login.Config)(
            sessionKey: String,
            rememberId: Option[String]
        ): IO[Login.Result] = IO.raiseError(new Exception("not used"))
        def removeRememberToken(token: String): IO[Int] =
          IO.raiseError(new Exception("not used"))
      }
      req = Request[IO](
        Method.GET,
        Uri.unsafeFromString("https://example.org/api/v1/open/auth/openid/resume")
      )
      resp <- OpenId
        .handle[IO](backend(signup, login), cfg)
        .handle(req, provider, Some(userInfo))
      acc <- captured.get
    } yield {
      assertEquals(resp.status, Status.SeeOther)
      assertEquals(acc.flatMap(_.email), Some(email))
    }
  }

  private def backend(signupImpl: OSignup[IO], loginImpl: Login[IO]): BackendApp[IO] =
    new BackendApp[IO] {
      def login: Login[IO] = loginImpl
      def signup: OSignup[IO] = signupImpl
      def collective = ???
      def source = ???
      def tag = ???
      def equipment = ???
      def organization = ???
      def upload = ???
      def node = ???
      def job = ???
      def item = ???
      def itemSearch = ???
      def attachment = ???
      def fulltext = ???
      def mail = ???
      def joex = ???
      def userTask = ???
      def folder = ???
      def customFields = ???
      def clientSettings = ???
      def totp = ???
      def share = ???
      def pubSub = ???
      def events = ???
      def notification = ???
      def bookmarks = ???
      def fileRepository = ???
      def itemLink = ???
      def downloadAll = ???
      def addons = ???
      def search = ???
      def commands(eventContext: Option[EventContext]) = ???
    }
}
