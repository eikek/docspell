/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.signup

import cats.effect._

import docspell.common._
import docspell.store.DatabaseTest
import docspell.store.records.RUser

class OSignupTest extends DatabaseTest {

  override def munitFixtures = h2Memory

  test("setupExternal stores email for a new external account") {
    val store = h2Store()
    val coll = Ident.unsafe("acme")
    val login = Ident.unsafe("alice")
    val email = "alice@example.org"

    OSignup[IO](store).use { signup =>
      for {
        res <- signup.setupExternal(
          ExternalAccount(coll, login, AccountSource.OpenId, Some(email))
        )
        user <- store.transact(RUser.findByAccount(AccountId(coll, login)))
      } yield {
        assertEquals(res, SignupResult.Success)
        assertEquals(user.flatMap(_.email), Some(email))
      }
    }
  }
}
