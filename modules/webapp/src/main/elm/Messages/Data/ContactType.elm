{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.ContactType exposing
    ( de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.ContactType exposing (ContactType(..))


gb : ContactType -> String
gb ct =
    case ct of
        Phone ->
            "Phone"

        Mobile ->
            "Mobile"

        Fax ->
            "Fax"

        Email ->
            "Email"

        Website ->
            "Website"


de : ContactType -> String
de ct =
    case ct of
        Phone ->
            "Telefon"

        Mobile ->
            "Mobil"

        Fax ->
            "Fax"

        Email ->
            "E-Mail"

        Website ->
            "Webseite"


fr : ContactType -> String
fr ct =
    case ct of
        Phone ->
            "Téléphone"

        Mobile ->
            "Portable"

        Fax ->
            "Fax"

        Email ->
            "Email"

        Website ->
            "Web"


ja : ContactType -> String
ja ct =
    case ct of
        Phone ->
            "電話"

        Mobile ->
            "モバイル"

        Fax ->
            "ファックス"

        Email ->
            "メール"

        Website ->
            "ウェブサイト"


pt : ContactType -> String
pt ct =
    case ct of
        Phone ->
            "Telefone"

        Mobile ->
            "Celular"

        Fax ->
            "Fax"

        Email ->
            "E-mail"

        Website ->
            "Website"


zh : ContactType -> String
zh ct =
    case ct of
        Phone ->
            "電話"

        Mobile ->
            "手機"

        Fax ->
            "傳真"

        Email ->
            "電子郵件"

        Website ->
            "網站"
