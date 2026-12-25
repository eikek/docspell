{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.Direction exposing
    ( de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.Direction exposing (Direction(..))


gb : Direction -> String
gb dir =
    case dir of
        Incoming ->
            "Incoming"

        Outgoing ->
            "Outgoing"


de : Direction -> String
de dir =
    case dir of
        Incoming ->
            "Eingehend"

        Outgoing ->
            "Ausgehend"


fr : Direction -> String
fr dir =
    case dir of
        Incoming ->
            "Entrant"

        Outgoing ->
            "Sortant"


ja : Direction -> String
ja dir =
    case dir of
        Incoming ->
            "受信"

        Outgoing ->
            "送信済み"


pt : Direction -> String
pt dir =
    case dir of
        Incoming ->
            "Entrada"

        Outgoing ->
            "Saída"


zh : Direction -> String
zh dir =
    case dir of
        Incoming ->
            "收件"

        Outgoing ->
            "寄件"
