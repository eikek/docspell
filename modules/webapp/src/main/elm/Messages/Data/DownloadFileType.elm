{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.DownloadFileType exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Data.DownloadFileType exposing (DownloadFileType(..))


type alias Texts =
    DownloadFileType -> String


gb : Texts
gb ft =
    case ft of
        Converted ->
            "Converted PDF files"

        Originals ->
            "Original files"


de : Texts
de ft =
    case ft of
        Converted ->
            "Konvertierte PDF Dateien"

        Originals ->
            "Original Dateien"


fr : Texts
fr ft =
    case ft of
        Converted ->
            "Fichiers PDF convertis"

        Originals ->
            "Fichiers originaux"


ja : Texts
ja ft =
    case ft of
        Converted ->
            "変換済みPDFファイル"

        Originals ->
            "元のファイル"


pt : Texts
pt ft =
    case ft of
        Converted ->
            "Arquivos PDF convertidos"

        Originals ->
            "Arquivos originais"


zh : Texts
zh ft =
    case ft of
        Converted ->
            "轉換後的 PDF 檔案"

        Originals ->
            "原始檔案"
