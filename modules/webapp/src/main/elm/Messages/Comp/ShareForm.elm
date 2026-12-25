{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ShareForm exposing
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
    , queryLabel : String
    , enabled : String
    , password : String
    , publishUntil : String
    , clearPassword : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , queryLabel = "Query"
    , enabled = "Enabled"
    , password = "Password"
    , publishUntil = "Publish Until"
    , clearPassword = "Remove password"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , queryLabel = "Abfrage"
    , enabled = "Aktiv"
    , password = "Passwort"
    , publishUntil = "Publiziert bis"
    , clearPassword = "Passwort entfernen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , queryLabel = "Requête"
    , enabled = "Actif"
    , password = "Mot de passe"
    , publishUntil = "Publié jusqu'au"
    , clearPassword = "Supprimer le mot de passe"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , queryLabel = "検索"
    , enabled = "有効"
    , password = "パスワード"
    , publishUntil = "公開期限"
    , clearPassword = "パスワードを削除"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , queryLabel = "Consulta"
    , enabled = "Habilitado"
    , password = "Senha"
    , publishUntil = "Publicar até"
    , clearPassword = "Remover senha"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , queryLabel = "查詢"
    , enabled = "已啟用"
    , password = "密碼"
    , publishUntil = "發布至"
    , clearPassword = "移除密碼"
    }
