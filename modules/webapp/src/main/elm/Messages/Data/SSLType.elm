{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.SSLType exposing
    ( de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.SSLType exposing (SSLType(..))


gb : SSLType -> String
gb st =
    case st of
        None ->
            "None"

        SSL ->
            "SSL/TLS"

        StartTLS ->
            "StartTLS"


de : SSLType -> String
de st =
    case st of
        None ->
            "Keine"

        SSL ->
            "SSL/TLS"

        StartTLS ->
            "StartTLS"


fr : SSLType -> String
fr st =
    case st of
        None ->
            "Aucun"

        SSL ->
            "SSL/TLS"

        StartTLS ->
            "StartTLS"


ja : SSLType -> String
ja st =
    case st of
        None ->
            "なし"

        SSL ->
            "SSL/TLS"

        StartTLS ->
            "StartTLS"


pt : SSLType -> String
pt st =
    case st of
        None ->
            "Nenhum"

        SSL ->
            "SSL/TLS"

        StartTLS ->
            "StartTLS"


zh : SSLType -> String
zh st =
    case st of
        None ->
            "無"

        SSL ->
            "SSL/TLS"

        StartTLS ->
            "StartTLS"
