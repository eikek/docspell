{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemMerge exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Basics
import Messages.Comp.HttpError
import Messages.DateFormat
import Messages.UiLanguage


type alias Texts =
    { basics : Messages.Basics.Texts
    , httpError : Http.Error -> String
    , formatDateLong : Int -> String
    , formatDateShort : Int -> String
    , cancelView : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.English tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.English tz
    , cancelView = "Cancel"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.German tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.German tz
    , cancelView = "Abbrechen"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.French tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.French tz
    , cancelView = "Annuler"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.Japanese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Japanese tz
    , cancelView = "キャンセル"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.Portuguese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Portuguese tz
    , cancelView = "Cancelar"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.Chinese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Chinese tz
    , cancelView = "取消"
    }
