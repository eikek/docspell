{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.CustomFieldForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.CustomFieldType exposing (CustomFieldType)
import Http
import Messages.Basics
import Messages.Comp.HttpError
import Messages.Data.CustomFieldType


type alias Texts =
    { basics : Messages.Basics.Texts
    , reallyDeleteField : String
    , fieldTypeLabel : CustomFieldType -> String
    , httpError : Http.Error -> String
    , createCustomField : String
    , modifyTypeWarning : String
    , nameInfo : String
    , fieldFormat : String
    , fieldFormatInfo : String
    , label : String
    , labelInfo : String
    , deleteThisField : String
    , fieldNameRequired : String
    , fieldTypeRequired : String
    , updateSuccessful : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , reallyDeleteField = "Really delete this custom field?"
    , fieldTypeLabel = Messages.Data.CustomFieldType.gb
    , httpError = Messages.Comp.HttpError.gb
    , createCustomField = "Create a new custom field."
    , modifyTypeWarning =
        "Note that changing the format may "
            ++ "result in invisible values in the ui, if they don't comply to the new format!"
    , nameInfo =
        "The name uniquely identifies this field. It must be a valid "
            ++ "identifier, not contain spaces or weird characters."
    , fieldFormat = "Field Format"
    , fieldFormatInfo =
        "A field must have a format. Values are validated "
            ++ "according to this format."
    , label = "Label"
    , labelInfo =
        "The user defined label for this field. This is used to represent "
            ++ "this field in the ui. If not present, the name is used."
    , deleteThisField = "Delete this field"
    , fieldNameRequired = "A name is required."
    , fieldTypeRequired = "A type is required."
    , updateSuccessful = "Field has been saved."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , reallyDeleteField = "Das Benutzerfeld wirklich löschen?"
    , fieldTypeLabel = Messages.Data.CustomFieldType.de
    , httpError = Messages.Comp.HttpError.de
    , createCustomField = "Ein neues Benutzerfeld erstellen."
    , modifyTypeWarning =
        "Beachte, dass eine Änderung im Format zu nicht sichtbaren Werten führen kann, falls diese dem "
            ++ "neuen Format nicht entsprechen!"
    , nameInfo =
        "Der Name des Feldes identifiziert es eindeutig und wird in erweiterten Suchanfragen "
            ++ "verwendet. Es muss eine gültige ID sein, darf also keine Leerzeichen oder "
            ++ "Sonderzeichen enthalten."
    , fieldFormat = "Feldformat"
    , fieldFormatInfo =
        "Ein Feld muss ein Format haben. Werte werden dagegen validiert."
    , label = "Bezeichnung"
    , labelInfo =
        "Diese Bezeichnung erscheint in der Benutzeroberfläche für dieses Feld. Es kann im Gegensatz zum Namen "
            ++ "Leer- und Sonderzeichen enthalten. Falls nicht angegeben, wird der Name verwendet."
    , deleteThisField = "Dieses Feld löschen"
    , fieldNameRequired = "Ein Name ist erforderlich."
    , fieldTypeRequired = "Ein Format ist erforderlich."
    , updateSuccessful = "Das Feld wurde gespeichert."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , reallyDeleteField = "Confirmer la suppression de ce champs ?"
    , fieldTypeLabel = Messages.Data.CustomFieldType.fr
    , httpError = Messages.Comp.HttpError.fr
    , createCustomField = "Créer un champs personnalisé."
    , modifyTypeWarning =
        "Le changement de format peut rendre certaines valeurs invisibles"
            ++ " si elles ne respectent pas le nouveau format !"
    , nameInfo =
        "Le nom propre de ce champs. Cela doit être un identifiant "
            ++ "valide et ne contenir ni espace ni charactères spéciaux."
    , fieldFormat = "Format du champs"
    , fieldFormatInfo =
        "Un champs doit avoir un format. Les valeurs sont validées"
            ++ " selon ce format."
    , label = "Label"
    , labelInfo =
        "Label utilisateur de ce champs. Utilisé dans l'UI."
            ++ "si absent, le nom est utilisé"
    , deleteThisField = "Supprimer ce champs"
    , fieldNameRequired = "Nom  requis."
    , fieldTypeRequired = "Type requis."
    , updateSuccessful = "Champs enregistré."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , reallyDeleteField = "このカスタムフィールドを本当に削除しますか？"
    , fieldTypeLabel = Messages.Data.CustomFieldType.ja
    , httpError = Messages.Comp.HttpError.ja
    , createCustomField = "新しいカスタムフィールドを作成します。"
    , modifyTypeWarning = "形式を変更すると、 "
            ++ "result in invisible values in the ui, if they don't comply to the new format!"
    , nameInfo = "名前はこのフィールドを一意に識別します。有効な "
            ++ "identifier, not contain spaces or weird characters."
    , fieldFormat = "フィールド形式"
    , fieldFormatInfo = "フィールドには形式が必要です。値は以下で検証されます： "
            ++ "according to this format."
    , label = "ラベル"
    , labelInfo = "このフィールドのユーザー定義ラベルです。これは、 "
            ++ "this field in the ui. If not present, the name is used."
    , deleteThisField = "このフィールドを削除"
    , fieldNameRequired = "名前を入力してください。"
    , fieldTypeRequired = "タイプを選択してください。"
    , updateSuccessful = "フィールドを保存しました。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , reallyDeleteField = "Deseja realmente excluir este campo personalizado?"
    , fieldTypeLabel = Messages.Data.CustomFieldType.pt
    , httpError = Messages.Comp.HttpError.pt
    , createCustomField = "Criar um novo campo personalizado."
    , modifyTypeWarning =
        "Observe que alterar o formato pode resultar em valores invisíveis na interface, caso eles não estejam de acordo com o novo formato!"
            ++ "result in invisible values in the ui, if they don't comply to the new format!"
    , nameInfo =
        "O nome identifica este campo de forma exclusiva. Ele deve ser um identificador válido e não conter espaços nem caracteres especiais."
            ++ "identifier, not contain spaces or weird characters."
    , fieldFormat = "Formato do campo"
    , fieldFormatInfo =
        "Um campo deve ter um formato. Os valores são validados de acordo com este formato."
            ++ "according to this format."
    , label = "Rótulo"
    , labelInfo =
        "O rótulo definido pelo usuário para este campo. É usado para representar este campo na interface. Se não estiver presente, o nome será usado."
            ++ "this field in the ui. If not present, the name is used."
    , deleteThisField = "Excluir este campo"
    , fieldNameRequired = "Um nome é obrigatório."
    , fieldTypeRequired = "Um tipo é obrigatório."
    , updateSuccessful = "O campo foi salvo."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , reallyDeleteField = "確定要刪除此自訂欄位嗎？"
    , fieldTypeLabel = Messages.Data.CustomFieldType.zh
    , httpError = Messages.Comp.HttpError.zh
    , createCustomField = "建立新的自訂欄位。"
    , modifyTypeWarning =
        "請注意，變更格式可能導致不符合新格式的值"
            ++ "在介面中無法顯示！"
    , nameInfo =
        "名稱可唯一識別此欄位，必須是有效的"
            ++ "識別碼，不得包含空格或特殊字元。"
    , fieldFormat = "欄位格式"
    , fieldFormatInfo =
        "欄位必須有格式，值會依此格式"
            ++ "進行驗證。"
    , label = "標籤"
    , labelInfo =
        "使用者為此欄位定義的標籤，用於在介面中表示"
            ++ "此欄位；若未設定，則使用名稱。"
    , deleteThisField = "刪除此欄位"
    , fieldNameRequired = "名稱為必填。"
    , fieldTypeRequired = "類型為必填。"
    , updateSuccessful = "欄位已儲存。"
    }
