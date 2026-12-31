{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.CustomFieldTable exposing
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
    , nameLabel : String
    , format : String
    , usageCount : String
    , formatDateShort : Int -> String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , nameLabel = "Name/Label"
    , format = "Format"
    , usageCount = "#Usage"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.English tz
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , nameLabel = "Name/Label"
    , format = "Format"
    , usageCount = "#Nutzung"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.German tz
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , nameLabel = "Nom/Label"
    , format = "Format"
    , usageCount = "#Utilisations"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.French tz
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , nameLabel = "名前/ラベル"
    , format = "形式"
    , usageCount = "#使用状況"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Japanese tz
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , nameLabel = "Nome/Rótulo"
    , format = "Formato"
    , usageCount = "Nº de usos"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Portuguese tz
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , nameLabel = "名稱／標籤"
    , format = "格式"
    , usageCount = "使用次數"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Chinese tz
    }
