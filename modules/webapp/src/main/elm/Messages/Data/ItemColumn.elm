{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.ItemColumn exposing (Texts, de, fr
    , ja, gb, pt)

import Data.ItemColumn exposing (ItemColumn(..))


type alias Texts =
    { header : ItemColumn -> String
    , label : ItemColumn -> String
    }


gb : Texts
gb =
    let
        headerName col =
            case col of
                Name ->
                    "Name"

                DateLong ->
                    "Date"

                DateShort ->
                    "Date"

                DueDateLong ->
                    "Due date"

                DueDateShort ->
                    "Due date"

                Folder ->
                    "Folder"

                Correspondent ->
                    "Correspondent"

                Concerning ->
                    "Concerning"

                Tags ->
                    "Tags"
    in
    { header = headerName
    , label =
        \col ->
            case col of
                DateShort ->
                    headerName col ++ " (short)"

                DateLong ->
                    headerName col ++ " (long)"

                DueDateShort ->
                    headerName col ++ " (short)"

                DueDateLong ->
                    headerName col ++ " (long)"

                _ ->
                    headerName col
    }


de : Texts
de =
    let
        headerName col =
            case col of
                Name ->
                    "Name"

                DateLong ->
                    "Datum"

                DateShort ->
                    "Datum"

                DueDateLong ->
                    "Fälligkeitsdatum"

                DueDateShort ->
                    "Fälligkeitsdatum"

                Folder ->
                    "Ordner"

                Correspondent ->
                    "Korrespondent"

                Concerning ->
                    "Betreffend"

                Tags ->
                    "Tags"
    in
    { header = headerName
    , label =
        \col ->
            case col of
                DateShort ->
                    headerName col ++ " (kurz)"

                DateLong ->
                    headerName col ++ " (lang)"

                DueDateShort ->
                    headerName col ++ " (kurz)"

                DueDateLong ->
                    headerName col ++ " (lang)"

                _ ->
                    headerName col
    }


fr : Texts
fr =
    let
        headerName col =
            case col of
                Name ->
                    "Nom"

                DateLong ->
                    "Date"

                DateShort ->
                    "Date"

                DueDateLong ->
                    "Date d'échéance"

                DueDateShort ->
                    "Date d'échéance"

                Folder ->
                    "Dossier"

                Correspondent ->
                    "Correspondant"

                Concerning ->
                    "Concerné"

                Tags ->
                    "Tags"
    in
    { header = headerName
    , label =
        \col ->
            case col of
                DateShort ->
                    headerName col ++ " (court)"

                DateLong ->
                    headerName col ++ " (long)"

                DueDateShort ->
                    headerName col ++ " (court)"

                DueDateLong ->
                    headerName col ++ " (long)"

                _ ->
                    headerName col
    }


ja : Texts
ja =
    let
        headerName col =
            case col of
                Name ->
                    "Name"

                DateLong ->
                    "日付"

                DateShort ->
                    "日付"

                DueDateLong ->
                    "Due date"

                DueDateShort ->
                    "Due date"

                Folder ->
                    "フォルダ"

                Correspondent ->
                    "対応者"

                Concerning ->
                    "に関する"

                Tags ->
                    "Tags"
    in
    { header = headerName
    , label =
        \col ->
            case col of
                DateShort ->
                    headerName col ++ " (short)"

                DateLong ->
                    headerName col ++ " (long)"

                DueDateShort ->
                    headerName col ++ " (short)"

                DueDateLong ->
                    headerName col ++ " (long)"

                _ ->
                    headerName col
    }


pt : Texts
pt =
    let
        headerName col =
            case col of
                Name ->
                    "Nome"

                DateLong ->
                    "Data"

                DateShort ->
                    "Data"

                DueDateLong ->
                    "Data de vencimento"

                DueDateShort ->
                    "Data de vencimento"

                Folder ->
                    "Pasta"

                Correspondent ->
                    "Correspondente"

                Concerning ->
                    "Assunto"

                Tags ->
                    "Etiquetas"
    in
    { header = headerName
    , label =
        \col ->
            case col of
                DateShort ->
                    headerName col ++ " (curto)"

                DateLong ->
                    headerName col ++ " (longo)"

                DueDateShort ->
                    headerName col ++ " (curto)"

                DueDateLong ->
                    headerName col ++ " (longo)"

                _ ->
                    headerName col
    }
