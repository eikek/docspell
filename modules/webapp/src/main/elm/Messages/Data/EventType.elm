{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.EventType exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.EventType exposing (EventType(..))


type alias Texts =
    { name : String
    , info : String
    }


gb : EventType -> Texts
gb et =
    case et of
        TagsChanged ->
            { name = "Tags changed"
            , info = "Whenever a tag on an item is added or removed"
            }

        SetFieldValue ->
            { name = "Set field value"
            , info = "Whenever a custom field is set to a value"
            }

        DeleteFieldValue ->
            { name = "Delete field value"
            , info = "Whenever a custom field is removed"
            }

        JobSubmitted ->
            { name = "Job submitted"
            , info = "Whenever a new job is submitted"
            }

        JobDone ->
            { name = "Job done"
            , info = "Whenever a new job finished"
            }


de : EventType -> Texts
de et =
    case et of
        TagsChanged ->
            { name = "Tags geändert"
            , info = "Wenn ein tag hinzugefügt oder entfernt wird"
            }

        SetFieldValue ->
            { name = "Benutzerfeldwert ändert"
            , info = "Wenn für ein Benutzerfeld ein Wert gesetzt wird"
            }

        DeleteFieldValue ->
            { name = "Benutzerfeldwert entfernt"
            , info = "Wenn der Wert für ein Benuzterfeld entfernt wird"
            }

        JobSubmitted ->
            { name = "Auftrag gestartet"
            , info = "Wenn ein neuer Auftrag gestartet wird"
            }

        JobDone ->
            { name = "Auftrag beendet"
            , info = "Wenn ein Auftrag beendet wurde"
            }


fr : EventType -> Texts
fr et =
    case et of
        TagsChanged ->
            { name = "Tags changés"
            , info = "Quand un tag est ajouté ou supprimé d'un document"
            }

        SetFieldValue ->
            { name = "Valeur de champs affectée"
            , info = "Quand une valeur est affectée à un champs personnalisé"
            }

        DeleteFieldValue ->
            { name = "Champs supprimé"
            , info = "Quand un champs personnalisé est supprimé"
            }

        JobSubmitted ->
            { name = "Tâche soumise"
            , info = "Quand une nouvelle tâche est soumise"
            }

        JobDone ->
            { name = "Tâche terminée"
            , info = "Quand une tâche est terminée"
            }


ja : EventType -> Texts
ja et =
    case et of
        TagsChanged ->
            { name = "タグを変更しました"
            , info = "アイテムのタグが追加または削除されるたびに"
            }

        SetFieldValue ->
            { name = "フィールド値を設定"
            , info = "カスタムフィールドに値が設定されるたびに"
            }

        DeleteFieldValue ->
            { name = "フィールド値を削除"
            , info = "カスタムフィールドが削除されるたびに"
            }

        JobSubmitted ->
            { name = "送信済み"
            , info = "新しいジョブが送信されるたびに"
            }

        JobDone ->
            { name = "完了しました"
            , info = "新しいジョブが完了するたびに"
            }


pt : EventType -> Texts
pt et =
    case et of
        TagsChanged ->
            { name = "Tarefa concluída"
            , info = "Sempre que uma nova tarefa for concluída"
            }

        SetFieldValue ->
            { name = "Tarefa concluída"
            , info = "Sempre que uma nova tarefa for concluída"
            }

        DeleteFieldValue ->
            { name = "Tarefa concluída"
            , info = "Sempre que uma nova tarefa for concluída"
            }

        JobSubmitted ->
            { name = "Tarefa concluída"
            , info = "Sempre que uma nova tarefa for concluída"
            }

        JobDone ->
            { name = "Tarefa concluída"
            , info = "Sempre que uma nova tarefa for concluída"
            }


zh : EventType -> Texts
zh et =
    case et of
        TagsChanged ->
            { name = "標籤已變更"
            , info = "每當文件上的標籤被新增或移除時"
            }

        SetFieldValue ->
            { name = "設定欄位值"
            , info = "每當自訂欄位被設定為某個值時"
            }

        DeleteFieldValue ->
            { name = "刪除欄位值"
            , info = "每當自訂欄位被移除時"
            }

        JobSubmitted ->
            { name = "工作已提交"
            , info = "每當新工作被提交時"
            }

        JobDone ->
            { name = "工作完成"
            , info = "每當新工作完成時"
            }
