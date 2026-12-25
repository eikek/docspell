{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.PeriodicQueryTaskForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Basics
import Messages.Comp.BookmarkDropdown
import Messages.Comp.CalEventInput
import Messages.Comp.ChannelForm
import Messages.Comp.ChannelRefInput
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , calEventInput : Messages.Comp.CalEventInput.Texts
    , channelForm : Messages.Comp.ChannelForm.Texts
    , bookmarkDropdown : Messages.Comp.BookmarkDropdown.Texts
    , channelRef : Messages.Comp.ChannelRefInput.Texts
    , httpError : Http.Error -> String
    , reallyDeleteTask : String
    , startOnce : String
    , startTaskNow : String
    , deleteThisTask : String
    , enableDisable : String
    , summary : String
    , summaryInfo : String
    , schedule : String
    , scheduleClickForHelp : String
    , scheduleInfo : String
    , queryLabel : String
    , invalidCalEvent : String
    , channelRequired : String
    , queryStringRequired : String
    , channelHeader : String
    , messageContentTitle : String
    , messageContentLabel : String
    , messageContentInfo : String
    , messageContentPlaceholder : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , calEventInput = Messages.Comp.CalEventInput.gb tz
    , channelForm = Messages.Comp.ChannelForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , bookmarkDropdown = Messages.Comp.BookmarkDropdown.gb
    , channelRef = Messages.Comp.ChannelRefInput.gb
    , reallyDeleteTask = "Really delete this notification task?"
    , startOnce = "Start Once"
    , startTaskNow = "Start this task now"
    , deleteThisTask = "Delete this task"
    , enableDisable = "Enable or disable this task."
    , summary = "Summary"
    , summaryInfo = "Some human readable name, only for displaying"
    , schedule = "Schedule"
    , scheduleClickForHelp = "Click here for help"
    , scheduleInfo =
        "Specify how often and when this task should run. "
            ++ "Use English 3-letter weekdays. Either a single value, "
            ++ "a list (ex. 1,2,3), a range (ex. 1..3) or a '*' (meaning all) "
            ++ "is allowed for each part."
    , invalidCalEvent = "The calendar event is not valid."
    , queryLabel = "Query"
    , channelRequired = "A valid channel must be given."
    , queryStringRequired = "A query string and/or bookmark must be supplied"
    , channelHeader = "Channels"
    , messageContentTitle = "Customize message"
    , messageContentLabel = "Beginning of message"
    , messageContentInfo = "Insert text that is prependend to the generated message."
    , messageContentPlaceholder = "Hello, this is Docspell informing you about new items …"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , calEventInput = Messages.Comp.CalEventInput.de tz
    , channelForm = Messages.Comp.ChannelForm.de
    , httpError = Messages.Comp.HttpError.de
    , bookmarkDropdown = Messages.Comp.BookmarkDropdown.de
    , channelRef = Messages.Comp.ChannelRefInput.de
    , reallyDeleteTask = "Diesen Benachrichtigungsauftrag wirklich löschen?"
    , startOnce = "Jetzt starten"
    , startTaskNow = "Starte den Auftrag sofort"
    , deleteThisTask = "Den Auftrag löschen"
    , enableDisable = "Auftrag aktivieren oder deaktivieren"
    , summary = "Kurzbeschreibung"
    , summaryInfo = "Eine kurze lesbare Zusammenfassung, nur für die Anzeige"
    , schedule = "Zeitplan"
    , scheduleClickForHelp = "Klicke für Hilfe"
    , scheduleInfo =
        "Gib an, wie oft und wann der Auftrag laufen soll. "
            ++ "Verwende englische 3-Buchstaben Wochentage. Entweder ein einzelner Wert, "
            ++ "eine Liste (wie `1,2,3`), eine Bereich (wie `1..3`) oder ein '*' (für alle) "
            ++ "ist mögich für jeden Teil."
    , invalidCalEvent = "Das Kalenderereignis ist nicht gültig."
    , queryLabel = "Abfrage"
    , channelRequired = "Ein Versandkanal muss angegeben werden."
    , queryStringRequired = "Eine Suchabfrage und/oder ein Bookmark muss angegeben werden."
    , channelHeader = "Kanäle"
    , messageContentTitle = "Nachricht anpassen"
    , messageContentLabel = "Anfang der Nachricht"
    , messageContentInfo = "Dieser Text wird an den Anfang der generierten Nachricht angefügt."
    , messageContentPlaceholder = "Hallo, hier ist Docspell mit den nächsten Themen …"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , calEventInput = Messages.Comp.CalEventInput.fr tz
    , channelForm = Messages.Comp.ChannelForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , bookmarkDropdown = Messages.Comp.BookmarkDropdown.fr
    , channelRef = Messages.Comp.ChannelRefInput.fr
    , reallyDeleteTask = "Confirmer la suppresion de cette tâche ?"
    , startOnce = "Exécuter une seule fois"
    , startTaskNow = "Démarrer cette tâche maintenant"
    , deleteThisTask = "Supprimer cette tâche"
    , enableDisable = "Activer ou désactiver cette tâche"
    , summary = "Résumé"
    , summaryInfo = "Un nom, uniquement pour affichage"
    , schedule = "Programmation"
    , scheduleClickForHelp = "Cliquer pour l'aide"
    , scheduleInfo =
        "Spécifie la fréquence à laquelle cette tâche doit être lancée"
            ++ "Utiliser les jours de la semaine anglais en 3 lettres. Soit un valeur simple, "
            ++ "une liste (ex: 1,2,3), un interval (ex: 1..3) ou '*' (pour tous) "
            ++ "est autorisé pour chaque partie."
    , invalidCalEvent = "Evénement calendaire invalide"
    , queryLabel = "Requête"
    , channelRequired = "Un canal valide doit être spécifié"
    , queryStringRequired = "Un requête sous forme de chaine de caractères et/ou favoris sont requis"
    , channelHeader = "Canaux"
    , messageContentTitle = "Personnaliser le message"
    , messageContentLabel = "Début du message"
    , messageContentInfo = "Texte ajouté au message généré"
    , messageContentPlaceholder = "Bonjour, docspell vous informe de l'arrivée de nouveaux documents."
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , calEventInput = Messages.Comp.CalEventInput.ja tz
    , channelForm = Messages.Comp.ChannelForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , bookmarkDropdown = Messages.Comp.BookmarkDropdown.ja
    , channelRef = Messages.Comp.ChannelRefInput.ja
    , reallyDeleteTask = "この通知タスクを本当に削除しますか？"
    , startOnce = "一度だけ実行"
    , startTaskNow = "このタスクを今すぐ開始"
    , deleteThisTask = "このタスクを削除"
    , enableDisable = "このタスクを有効または無効にします。"
    , summary = "概要"
    , summaryInfo = "表示用の人間が読める名前"
    , schedule = "スケジュール"
    , scheduleClickForHelp = "ヘルプはこちらをクリック"
    , scheduleInfo =
        "このタスクを実行する頻度と時間を指定します。 "
            ++ "英語の3文字の曜日を使用します。単一の値、または "
            ++ "リスト（例：1,2,3）、範囲（例：1..3）、または「*」（すべてを意味する） "
            ++ "各パートに対して許可されます。"
    , invalidCalEvent = "カレンダーイベントが無効です。"
    , queryLabel = "クエリ"
    , channelRequired = "有効なチャンネルを指定してください。"
    , queryStringRequired = "クエリ文字列またはブックマークを入力してください"
    , channelHeader = "チャンネル"
    , messageContentTitle = "メッセージをカスタマイズ"
    , messageContentLabel = "メッセージの冒頭"
    , messageContentInfo = "生成されるメッセージの先頭に追加するテキストを入力してください。"
    , messageContentPlaceholder = "Docspellから新しいアイテムに関するお知らせです …"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , calEventInput = Messages.Comp.CalEventInput.pt tz
    , channelForm = Messages.Comp.ChannelForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , bookmarkDropdown = Messages.Comp.BookmarkDropdown.pt
    , channelRef = Messages.Comp.ChannelRefInput.pt
    , reallyDeleteTask = "Deseja realmente excluir esta tarefa de notificação?"
    , startOnce = "Executar uma vez"
    , startTaskNow = "Executar esta tarefa agora"
    , deleteThisTask = "Excluir esta tarefa"
    , enableDisable = "Ative ou desative esta tarefa."
    , summary = "Resumo"
    , summaryInfo = "Um nome legível para exibição"
    , schedule = "Agendamento"
    , scheduleClickForHelp = "Clique aqui para obter ajuda"
    , scheduleInfo =
        "Especifique a frequência e quando esta tarefa deve ser executada. "
            ++ "Use English 3-letter weekdays. Either a single value, "
            ++ "a list (ex. 1,2,3), a range (ex. 1..3) or a '*' (meaning all) "
            ++ "is allowed for each part."
    , invalidCalEvent = "O evento de calendário não é válido."
    , queryLabel = "Consulta"
    , channelRequired = "Um canal válido deve ser informado."
    , queryStringRequired = "Uma consulta de busca e/ou marcador deve ser informado"
    , channelHeader = "Canais"
    , messageContentTitle = "Personalizar mensagem"
    , messageContentLabel = "Início da mensagem"
    , messageContentInfo = "Insira o texto que será adicionado ao início da mensagem gerada."
    , messageContentPlaceholder = "Olá, aqui é o Docspell informando sobre novos itens …"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , calEventInput = Messages.Comp.CalEventInput.zh tz
    , channelForm = Messages.Comp.ChannelForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , bookmarkDropdown = Messages.Comp.BookmarkDropdown.zh
    , channelRef = Messages.Comp.ChannelRefInput.zh
    , reallyDeleteTask = "確定要刪除此通知任務嗎？"
    , startOnce = "立即執行一次"
    , startTaskNow = "立即開始此任務"
    , deleteThisTask = "刪除此任務"
    , enableDisable = "啟用或停用此任務。"
    , summary = "摘要"
    , summaryInfo = "易讀的名稱，僅供顯示"
    , schedule = "排程"
    , scheduleClickForHelp = "點擊這裡查看說明"
    , scheduleInfo =
        "指定此任務的執行頻率與時間。"
            ++ "星期請使用英文 3 字母縮寫。每個部分可填單一值、"
            ++ "清單（例如 1,2,3）、範圍（例如 1..3）或 '*'（表示全部），"
            ++ "皆可接受。"
    , invalidCalEvent = "行事曆事件無效。"
    , queryLabel = "查詢"
    , channelRequired = "必須提供有效的管道。"
    , queryStringRequired = "必須提供查詢字串及／或書籤"
    , channelHeader = "管道"
    , messageContentTitle = "自訂訊息"
    , messageContentLabel = "訊息開頭"
    , messageContentInfo = "插入要加在產生訊息開頭的文字。"
    , messageContentPlaceholder = "您好，這是 Docspell 通知您有新文件 …"
    }
