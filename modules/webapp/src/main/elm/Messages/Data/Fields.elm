{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.Fields exposing
    ( de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.Fields exposing (Field(..))


gb : Field -> String
gb field =
    case field of
        Tag ->
            "Tag"

        Folder ->
            "Folder"

        CorrOrg ->
            "Correspondent Organization"

        CorrPerson ->
            "Correspondent Person"

        ConcPerson ->
            "Concerning Person"

        ConcEquip ->
            "Concerned Equipment"

        Date ->
            "Date"

        DueDate ->
            "Due Date"

        Direction ->
            "Direction"

        PreviewImage ->
            "Preview Image"

        CustomFields ->
            "Custom Fields"

        SourceName ->
            "Item Source"


de : Field -> String
de field =
    case field of
        Tag ->
            "Tag"

        Folder ->
            "Ordner"

        CorrOrg ->
            "Korrespondierende Organisation"

        CorrPerson ->
            "Korrespondierende Person"

        ConcPerson ->
            "Betreffende Person"

        ConcEquip ->
            "Betreffende Ausstattung"

        Date ->
            "Datum"

        DueDate ->
            "Fälligkeitsdatum"

        Direction ->
            "Richtung"

        PreviewImage ->
            "Vorschaubild"

        CustomFields ->
            "Benutzerfelder"

        SourceName ->
            "Quelle"


fr : Field -> String
fr field =
    case field of
        Tag ->
            "Tag"

        Folder ->
            "Dossier"

        CorrOrg ->
            "Organisation correspondante"

        CorrPerson ->
            "Personne correspondante"

        ConcPerson ->
            "Personne concernée"

        ConcEquip ->
            "Équipement concerné"

        Date ->
            "Date"

        DueDate ->
            "Date d'échéance"

        Direction ->
            "Sens"

        PreviewImage ->
            "Aperçu"

        CustomFields ->
            "Champs personnalisés"

        SourceName ->
            "Source du document"


ja : Field -> String
ja field =
    case field of
        Tag ->
            "タグ"

        Folder ->
            "フォルダ"

        CorrOrg ->
            "対応組織"

        CorrPerson ->
            "対応者"

        ConcPerson ->
            "人物に関する"

        ConcEquip ->
            "関連機器"

        Date ->
            "日付"

        DueDate ->
            "期限"

        Direction ->
            "方向"

        PreviewImage ->
            "画像のプレビュー"

        CustomFields ->
            "カスタムフィールド"

        SourceName ->
            "アイテムソース"


pt : Field -> String
pt field =
    case field of
        Tag ->
            "Etiqueta"

        Folder ->
            "Pasta"

        CorrOrg ->
            "Organização correspondente"

        CorrPerson ->
            "Pessoa correspondente"

        ConcPerson ->
            "Pessoa interessada"

        ConcEquip ->
            "Equipamento relacionado"

        Date ->
            "Data"

        DueDate ->
            "Data de vencimento"

        Direction ->
            "Direção"

        PreviewImage ->
            "Imagem de visualização"

        CustomFields ->
            "Campos personalizados"

        SourceName ->
            "Origem do item"


zh : Field -> String
zh field =
    case field of
        Tag ->
            "標籤"

        Folder ->
            "資料夾"

        CorrOrg ->
            "往來組織"

        CorrPerson ->
            "往來人員"

        ConcPerson ->
            "相關人員"

        ConcEquip ->
            "相關設備"

        Date ->
            "日期"

        DueDate ->
            "到期日"

        Direction ->
            "方向"

        PreviewImage ->
            "預覽圖片"

        CustomFields ->
            "自訂欄位"

        SourceName ->
            "文件來源"
