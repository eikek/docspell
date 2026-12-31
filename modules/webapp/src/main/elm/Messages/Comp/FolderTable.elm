{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.FolderTable exposing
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
    , memberCount : String
    , formatDateShort : Int -> String
    , owner : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , memberCount = "#Member"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.English tz
    , owner = "Owner"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , memberCount = "#Mitglieder"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.German tz
    , owner = "Besitzer"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , memberCount = "#Membre"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.French tz
    , owner = "Propriétaire"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , memberCount = "#メンバー"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Japanese tz
    , owner = "所有者"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , memberCount = "Nº de membros"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Portuguese tz
    , owner = "Proprietário"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , memberCount = "成員數"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Chinese tz
    , owner = "擁有者"
    }
