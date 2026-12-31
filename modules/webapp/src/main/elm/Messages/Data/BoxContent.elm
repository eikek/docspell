{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.BoxContent exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Data.BoxContent exposing (BoxContent(..))


type alias Texts =
    { forContent : BoxContent -> String
    , queryBox : String
    , statsBox : String
    , messageBox : String
    , uploadBox : String
    }


gb : Texts
gb =
    updateForContent
        { forContent = \_ -> ""
        , queryBox = "Query box"
        , statsBox = "Statistics box"
        , messageBox = "Message box"
        , uploadBox = "Upload box"
        }


de : Texts
de =
    updateForContent
        { forContent = \_ -> ""
        , queryBox = "Suchabfrage Kachel"
        , statsBox = "Statistik Kachel"
        , messageBox = "Mitteilung Kachel"
        , uploadBox = "Datei hochladen Kachel"
        }


updateForContent : Texts -> Texts
updateForContent init =
    { init
        | forContent =
            \cnt ->
                case cnt of
                    BoxMessage _ ->
                        init.messageBox

                    BoxUpload _ ->
                        init.uploadBox

                    BoxQuery _ ->
                        init.queryBox

                    BoxStats _ ->
                        init.statsBox
    }


fr : Texts
fr =
    updateForContent
        { forContent = \_ -> ""
        , queryBox = "Boite de recherche"
        , statsBox = "Boite de statistique"
        , messageBox = "Boite de message"
        , uploadBox = "Boite d'envoi"
        }


ja : Texts
ja =
    updateForContent
        { forContent = \_ -> ""
        , queryBox = "検索ボックス"
        , statsBox = "統計ボックス"
        , messageBox = "メッセージボックス"
        , uploadBox = "アップロードボックス"
        }


pt : Texts
pt =
    updateForContent
        { forContent = \_ -> ""
        , queryBox = "Caixa de consulta"
        , statsBox = "Caixa de estatísticas"
        , messageBox = "Caixa de mensagens"
        , uploadBox = "Caixa de envio"
        }


zh : Texts
zh =
    updateForContent
        { forContent = \_ -> ""
        , queryBox = "查詢區塊"
        , statsBox = "統計區塊"
        , messageBox = "訊息區塊"
        , uploadBox = "上傳區塊"
        }
