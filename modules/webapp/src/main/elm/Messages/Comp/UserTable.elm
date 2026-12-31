{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.UserTable exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Messages.Basics
import Messages.DateFormat as DF
import Messages.UiLanguage


type alias Texts =
    { basics : Messages.Basics.Texts
    , login : String
    , state : String
    , source : String
    , email : String
    , logins : String
    , lastLogin : String
    , formatDateTime : Int -> String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , login = "Login"
    , state = "State"
    , source = "Type"
    , email = "E-Mail"
    , logins = "Logins"
    , lastLogin = "Last Login"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.English tz
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , login = "Benutzername"
    , state = "Status"
    , source = "Typ"
    , email = "E-Mail"
    , logins = "Anmeldungen"
    , lastLogin = "Letzte Anmeldung"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.German tz
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , login = "Identifiant"
    , state = "Etat"
    , source = "Type"
    , email = "E-Mail"
    , logins = "Connexions"
    , lastLogin = "Dernière connexion"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.French tz
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , login = "ログイン"
    , state = "状態"
    , source = "タイプ"
    , email = "E-Mail"
    , logins = "ログイン情報"
    , lastLogin = "最終ログイン"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Japanese tz
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , login = "Login"
    , state = "Status"
    , source = "Tipo"
    , email = "E-mail"
    , logins = "Acessos"
    , lastLogin = "Último acesso"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Portuguese tz
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , login = "登入"
    , state = "狀態"
    , source = "類型"
    , email = "電子郵件"
    , logins = "登入次數"
    , lastLogin = "最後登入"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Chinese tz
    }
