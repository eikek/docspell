/*
 * Copyright 2020 Eike K. & Contributors
 *
 * SPDX-License-Identifier: AGPL-3.0-or-later
 */

package docspell.backend.signup

import docspell.common._

final case class ExternalAccount(
    collName: Ident,
    login: Ident,
    source: AccountSource,
    email: Option[String] = None
) {

  def toAccountId: AccountId =
    AccountId(collName, login)
}

object ExternalAccount {
  def apply(accountId: AccountId): ExternalAccount =
    ExternalAccount(accountId.collective, accountId.user, AccountSource.OpenId)

  def apply(accountId: AccountId, email: Option[String]): ExternalAccount =
    ExternalAccount(accountId.collective, accountId.user, AccountSource.OpenId, email)

}
