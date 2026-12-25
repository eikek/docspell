{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemLinkForm exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Data.Direction exposing (Direction)
import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Comp.HttpError
import Messages.Comp.ItemSearchInput
import Messages.Data.Direction
import Messages.DateFormat as DF
import Messages.UiLanguage exposing (UiLanguage(..))


type alias Texts =
    { dateFormatLong : Int -> String
    , dateFormatShort : Int -> String
    , directionLabel : Direction -> String
    , itemSearchInput : Messages.Comp.ItemSearchInput.Texts
    , httpError : Http.Error -> String
    }


gb : TimeZone -> Texts
gb tz =
    { dateFormatLong = DF.formatDateLong English tz
    , dateFormatShort = DF.formatDateShort English tz
    , directionLabel = Messages.Data.Direction.gb
    , itemSearchInput = Messages.Comp.ItemSearchInput.gb
    , httpError = Messages.Comp.HttpError.gb
    }


de : TimeZone -> Texts
de tz =
    { dateFormatLong = DF.formatDateLong German tz
    , dateFormatShort = DF.formatDateShort German tz
    , directionLabel = Messages.Data.Direction.de
    , itemSearchInput = Messages.Comp.ItemSearchInput.de
    , httpError = Messages.Comp.HttpError.de
    }


fr : TimeZone -> Texts
fr tz =
    { dateFormatLong = DF.formatDateLong French tz
    , dateFormatShort = DF.formatDateShort French tz
    , directionLabel = Messages.Data.Direction.fr
    , itemSearchInput = Messages.Comp.ItemSearchInput.fr
    , httpError = Messages.Comp.HttpError.fr
    }


ja : TimeZone -> Texts
ja tz =
    { dateFormatLong = DF.formatDateLong Japanese tz
    , dateFormatShort = DF.formatDateShort Japanese tz
    , directionLabel = Messages.Data.Direction.ja
    , itemSearchInput = Messages.Comp.ItemSearchInput.ja
    , httpError = Messages.Comp.HttpError.ja
    }


pt : TimeZone -> Texts
pt tz =
    { dateFormatLong = DF.formatDateLong Portuguese tz
    , dateFormatShort = DF.formatDateShort Portuguese tz
    , directionLabel = Messages.Data.Direction.pt
    , itemSearchInput = Messages.Comp.ItemSearchInput.pt
    , httpError = Messages.Comp.HttpError.pt
    }


zh : TimeZone -> Texts
zh tz =
    { dateFormatLong = DF.formatDateLong Chinese tz
    , dateFormatShort = DF.formatDateShort Chinese tz
    , directionLabel = Messages.Data.Direction.zh
    , itemSearchInput = Messages.Comp.ItemSearchInput.zh
    , httpError = Messages.Comp.HttpError.zh
    }
