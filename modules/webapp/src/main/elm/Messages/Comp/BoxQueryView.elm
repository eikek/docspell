{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BoxQueryView exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Data.ItemTemplate as IT
import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Basics
import Messages.Comp.HttpError
import Messages.Data.Direction
import Messages.Data.ItemColumn
import Messages.DateFormat as DF
import Messages.UiLanguage


type alias Texts =
    { httpError : Http.Error -> String
    , errorOccurred : String
    , basics : Messages.Basics.Texts
    , noResults : String
    , templateCtx : IT.TemplateContext
    , itemColumn : Messages.Data.ItemColumn.Texts
    }


gb : TimeZone -> Texts
gb tz =
    { httpError = Messages.Comp.HttpError.gb
    , errorOccurred = "Error retrieving data."
    , basics = Messages.Basics.gb
    , noResults = "No items found."
    , templateCtx =
        { dateFormatLong = DF.formatDateLong Messages.UiLanguage.English tz
        , dateFormatShort = DF.formatDateShort Messages.UiLanguage.English tz
        , directionLabel = Messages.Data.Direction.gb
        }
    , itemColumn = Messages.Data.ItemColumn.gb
    }


de : TimeZone -> Texts
de tz =
    { httpError = Messages.Comp.HttpError.de
    , errorOccurred = "Fehler beim Laden der Daten."
    , basics = Messages.Basics.de
    , noResults = "Keine Dokumente gefunden."
    , templateCtx =
        { dateFormatLong = DF.formatDateLong Messages.UiLanguage.German tz
        , dateFormatShort = DF.formatDateShort Messages.UiLanguage.German tz
        , directionLabel = Messages.Data.Direction.de
        }
    , itemColumn = Messages.Data.ItemColumn.de
    }


fr : TimeZone -> Texts
fr tz =
    { httpError = Messages.Comp.HttpError.fr
    , errorOccurred = "Erreur lors de la récupération des données"
    , basics = Messages.Basics.fr
    , noResults = "Aucun document trouvé"
    , templateCtx =
        { dateFormatLong = DF.formatDateLong Messages.UiLanguage.French tz
        , dateFormatShort = DF.formatDateShort Messages.UiLanguage.French tz
        , directionLabel = Messages.Data.Direction.fr
        }
    , itemColumn = Messages.Data.ItemColumn.fr
    }


ja : TimeZone -> Texts
ja tz =
    { httpError = Messages.Comp.HttpError.ja
    , errorOccurred = "データの取得中にエラーが発生しました。"
    , basics = Messages.Basics.ja
    , noResults = "アイテムが見つかりません。"
    , templateCtx =
        { dateFormatLong = DF.formatDateLong Messages.UiLanguage.Japanese tz
        , dateFormatShort = DF.formatDateShort Messages.UiLanguage.Japanese tz
        , directionLabel = Messages.Data.Direction.ja
        }
    , itemColumn = Messages.Data.ItemColumn.ja
    }


pt : TimeZone -> Texts
pt tz =
    { httpError = Messages.Comp.HttpError.pt
    , errorOccurred = "Erro ao recuperar dados."
    , basics = Messages.Basics.pt
    , noResults = "Nenhum item encontrado."
    , templateCtx =
        { dateFormatLong = DF.formatDateLong Messages.UiLanguage.Portuguese tz
        , dateFormatShort = DF.formatDateShort Messages.UiLanguage.Portuguese tz
        , directionLabel = Messages.Data.Direction.pt
        }
    , itemColumn = Messages.Data.ItemColumn.pt
    }


zh : TimeZone -> Texts
zh tz =
    { httpError = Messages.Comp.HttpError.zh
    , errorOccurred = "擷取資料時發生錯誤。"
    , basics = Messages.Basics.zh
    , noResults = "找不到文件。"
    , templateCtx =
        { dateFormatLong = DF.formatDateLong Messages.UiLanguage.Chinese tz
        , dateFormatShort = DF.formatDateShort Messages.UiLanguage.Chinese tz
        , directionLabel = Messages.Data.Direction.zh
        }
    , itemColumn = Messages.Data.ItemColumn.zh
    }
