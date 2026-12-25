{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Page.Login exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Http
import Messages.Comp.HttpError


type alias Texts =
    { httpError : Http.Error -> String
    , loginToDocspell : String
    , username : String
    , collectiveSlashLogin : String
    , password : String
    , rememberMe : String
    , loginPlaceholder : String
    , passwordPlaceholder : String
    , loginButton : String
    , loginSuccessful : String
    , loginFailed : String
    , noAccount : String
    , signupLink : String
    , otpCode : String
    , or : String
    , oidcLogoutPending : String
    }


gb : Texts
gb =
    { httpError = Messages.Comp.HttpError.gb
    , loginToDocspell = "Login to Docspell"
    , username = "Username"
    , collectiveSlashLogin = "Collective / Login"
    , password = "Password"
    , rememberMe = "Remember Me"
    , loginPlaceholder = "Login"
    , passwordPlaceholder = "Password"
    , loginButton = "Login"
    , loginSuccessful = "Login successful"
    , loginFailed = "Login failed."
    , noAccount = "No account?"
    , signupLink = "Sign up!"
    , otpCode = "Authentication code"
    , or = "Or"
    , oidcLogoutPending = "You have been logged out from Docspell, but you may still be logged in at your authentication provider! Make sure to logout there as well, or login again by clicking the link below."
    }


de : Texts
de =
    { httpError = Messages.Comp.HttpError.de
    , loginToDocspell = "Docspell Anmeldung"
    , username = "Benutzer"
    , collectiveSlashLogin = "Kollektiv / Benutzer"
    , password = "Passwort"
    , rememberMe = "Anmeldung speichern"
    , loginPlaceholder = "Benutzer"
    , passwordPlaceholder = "Passwort"
    , loginButton = "Anmelden"
    , loginSuccessful = "Anmeldung erfolgreich"
    , loginFailed = "Anmeldung fehlgeschlagen."
    , noAccount = "Kein Konto?"
    , signupLink = "Hier registrieren!"
    , otpCode = "Authentifizierungscode"
    , or = "Oder"
    , oidcLogoutPending = "Du wurdest von Docspell abgemeldet, aber evtl. bist du immernoch bei deinem Authentifizierungs-Provider angemeldet! Melde dich auch dort ab, oder logge dich wieder zu Docspell ein indem du den Link unten klickst."
    }



--- TODO french translation


fr : Texts
fr =
    { httpError = Messages.Comp.HttpError.fr
    , loginToDocspell = "Connexion à  Docspell"
    , username = "Identifiant"
    , collectiveSlashLogin = "Groupe / Utilisateur"
    , password = "Mot de passe"
    , rememberMe = "Se souvenir de moi"
    , loginPlaceholder = "Identifiant"
    , passwordPlaceholder = "Mot de passe"
    , loginButton = "Identifiant"
    , loginSuccessful = "Identification réussie"
    , loginFailed = "Échec de la connexion."
    , noAccount = "Pas de compte ?"
    , signupLink = "S'incrire!"
    , otpCode = "Code d'authentification"
    , or = "Ou"
    , oidcLogoutPending = "You have been logged out from Docspell, but you may still be logged in at your authentication provider! Make sure to logout there as well, or login again by clicking the link below."
    }


ja : Texts
ja =
    { httpError = Messages.Comp.HttpError.ja
    , loginToDocspell = "Docspellにログイン"
    , username = "ユーザー名"
    , collectiveSlashLogin = "Collective / ログイン"
    , password = "パスワード"
    , rememberMe = "ログイン状態を保持する"
    , loginPlaceholder = "ログイン"
    , passwordPlaceholder = "パスワード"
    , loginButton = "ログイン"
    , loginSuccessful = "ログインに成功しました"
    , loginFailed = "ログインに失敗しました。"
    , noAccount = "アカウントをお持ちでないですか？"
    , signupLink = "新規登録！"
    , otpCode = "認証コード"
    , or = "または"
    , oidcLogoutPending = "Docspellからログアウトしましたが、認証プロバイダー側でログイン状態が維持されている可能性があります。そちらでもログアウトするか、下のリンクをクリックして再度ログインしてください。"
    }


pt : Texts
pt =
    { httpError = Messages.Comp.HttpError.pt
    , loginToDocspell = "Entrar no Docspell"
    , username = "Nome de usuário"
    , collectiveSlashLogin = "Coletivo / Login"
    , password = "Senha"
    , rememberMe = "Lembre-se de mim"
    , loginPlaceholder = "Login"
    , passwordPlaceholder = "Senha"
    , loginButton = "Entrar"
    , loginSuccessful = "Login realizado com sucesso"
    , loginFailed = "Falha no login."
    , noAccount = "Não tem uma conta?"
    , signupLink = "Cadastre-se!"
    , otpCode = "Código de autenticação"
    , or = "Ou"
    , oidcLogoutPending = "Você saiu do Docspell, mas ainda pode estar conectado ao seu provedor de autenticação! Certifique-se de sair de lá também ou faça login novamente clicando no link abaixo."
    }


zh : Texts
zh =
    { httpError = Messages.Comp.HttpError.zh
    , loginToDocspell = "登入 Docspell"
    , username = "使用者名稱"
    , collectiveSlashLogin = "群組／登入名稱"
    , password = "密碼"
    , rememberMe = "記住我"
    , loginPlaceholder = "登入"
    , passwordPlaceholder = "密碼"
    , loginButton = "登入"
    , loginSuccessful = "登入成功"
    , loginFailed = "登入失敗。"
    , noAccount = "還沒有帳號？"
    , signupLink = "註冊！"
    , otpCode = "驗證代碼"
    , or = "或"
    , oidcLogoutPending = "您已登出 Docspell，但可能仍登入於您的驗證提供者！請確保也在那裡登出，或點擊下方連結重新登入。"
    }
