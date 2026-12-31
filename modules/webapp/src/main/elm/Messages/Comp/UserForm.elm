{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.UserForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics


type alias Texts =
    { basics : Messages.Basics.Texts
    , login : String
    , state : String
    , email : String
    , password : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , login = "Login"
    , state = "State"
    , email = "E-Mail"
    , password = "Password"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , login = "Benutzername"
    , state = "Status"
    , email = "E-Mail"
    , password = "Passwort"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , login = "Identifiant"
    , state = "Etat"
    , email = "E-Mail"
    , password = "Mot de passe"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , login = "ログイン"
    , state = "状態"
    , email = "メールアドレス"
    , password = "パスワード"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , login = "Login"
    , state = "Status"
    , email = "E-mail"
    , password = "Senha"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , login = "登入"
    , state = "狀態"
    , email = "電子郵件"
    , password = "密碼"
    }
