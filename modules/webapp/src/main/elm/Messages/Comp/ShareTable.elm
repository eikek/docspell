{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ShareTable exposing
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
    , formatDateTime : Int -> String
    , active : String
    , publishUntil : String
    , user : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.English tz
    , active = "Active"
    , publishUntil = "Publish Until"
    , user = "User"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.German tz
    , active = "Aktiv"
    , publishUntil = "Publiziert bis"
    , user = "Benutzer"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.French tz
    , active = "Actif"
    , publishUntil = "Publié jusqu'au"
    , user = "Utilisateur"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Japanese tz
    , active = "アクティブ"
    , publishUntil = "公開期限"
    , user = "ユーザー"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Portuguese tz
    , active = "Ativo"
    , publishUntil = "Publicar até"
    , user = "Usuário"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Chinese tz
    , active = "有效"
    , publishUntil = "發布至"
    , user = "使用者"
    }
