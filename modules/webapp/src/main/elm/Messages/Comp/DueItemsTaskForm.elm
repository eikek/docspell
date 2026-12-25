{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.DueItemsTaskForm exposing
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
import Messages.Comp.CalEventInput
import Messages.Comp.ChannelForm
import Messages.Comp.ChannelRefInput
import Messages.Comp.HttpError
import Messages.Comp.TagDropdown
import Messages.Data.ChannelType


type alias Texts =
    { basics : Messages.Basics.Texts
    , calEventInput : Messages.Comp.CalEventInput.Texts
    , httpError : Http.Error -> String
    , channelForm : Messages.Comp.ChannelForm.Texts
    , tagDropdown : Messages.Comp.TagDropdown.Texts
    , channelType : Messages.Data.ChannelType.Texts
    , channelRef : Messages.Comp.ChannelRefInput.Texts
    , reallyDeleteTask : String
    , startOnce : String
    , startTaskNow : String
    , deleteThisTask : String
    , enableDisable : String
    , summary : String
    , summaryInfo : String
    , tagsInclude : String
    , tagsIncludeInfo : String
    , tagsExclude : String
    , tagsExcludeInfo : String
    , remindDaysInfo : String
    , remindDaysLabel : String
    , capOverdue : String
    , capOverdueInfo : String
    , schedule : String
    , scheduleClickForHelp : String
    , scheduleInfo : String
    , connectionMissing : String
    , invalidCalEvent : String
    , remindDaysRequired : String
    , recipientsRequired : String
    , queryLabel : String
    , channelRequired : String
    , channelHeader : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , calEventInput = Messages.Comp.CalEventInput.gb tz
    , httpError = Messages.Comp.HttpError.gb
    , channelForm = Messages.Comp.ChannelForm.gb
    , tagDropdown = Messages.Comp.TagDropdown.gb
    , channelType = Messages.Data.ChannelType.gb
    , channelRef = Messages.Comp.ChannelRefInput.gb
    , reallyDeleteTask = "Really delete this notification task?"
    , startOnce = "Start Once"
    , startTaskNow = "Start this task now"
    , deleteThisTask = "Delete this task"
    , enableDisable = "Enable or disable this task."
    , summary = "Summary"
    , summaryInfo = "Some human readable name, only for displaying"
    , tagsInclude = "Tags Include (and)"
    , tagsIncludeInfo = "Items must have all the tags specified here."
    , tagsExclude = "Tags Exclude (or)"
    , tagsExcludeInfo = "Items must not have any tag specified here."
    , remindDaysLabel = "Remind Days"
    , remindDaysInfo = "Select items with a due date *lower than* `today+remindDays`"
    , capOverdue = "Cap overdue items"
    , capOverdueInfo = "If checked, only items with a due date *greater than* `today - remindDays` are considered."
    , schedule = "Schedule"
    , scheduleClickForHelp = "Click here for help"
    , scheduleInfo =
        "Specify how often and when this task should run. "
            ++ "Use English 3-letter weekdays. Either a single value, "
            ++ "a list (ex. 1,2,3), a range (ex. 1..3) or a '*' (meaning all) "
            ++ "is allowed for each part."
    , connectionMissing = "No E-Mail connections configured. Goto E-Mail Settings to add one."
    , invalidCalEvent = "The calendar event is not valid."
    , remindDaysRequired = "Remind-Days is required."
    , recipientsRequired = "At least one recipient is required."
    , queryLabel = "Query"
    , channelRequired = "A valid channel must be given."
    , channelHeader = "Channels"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , calEventInput = Messages.Comp.CalEventInput.de tz
    , httpError = Messages.Comp.HttpError.de
    , channelForm = Messages.Comp.ChannelForm.de
    , tagDropdown = Messages.Comp.TagDropdown.de
    , channelType = Messages.Data.ChannelType.de
    , channelRef = Messages.Comp.ChannelRefInput.de
    , reallyDeleteTask = "Diesen Benachrichtigungsauftrag wirklich löschen?"
    , startOnce = "Jetzt starten"
    , startTaskNow = "Starte den Auftrag sofort"
    , deleteThisTask = "Den Auftrag löschen"
    , enableDisable = "Auftrag aktivieren oder deaktivieren"
    , summary = "Kurzbeschreibung"
    , summaryInfo = "Eine kurze lesbare Zusammenfassung, nur für die Anzeige"
    , tagsInclude = "Tags verknüpft (&&)"
    , tagsIncludeInfo = "Dokumente müssen alle diese Tags haben."
    , tagsExclude = "Tags nicht verknüpft (||)"
    , tagsExcludeInfo = "Dokumente dürfen keine dieser Tags haben."
    , remindDaysLabel = "Fälligkeit in Tagen"
    , remindDaysInfo = "Wähle Dokumente, die in weniger als diesen Tagen fällig sind."
    , capOverdue = "Ignoriere überfällige Dokumente"
    , capOverdueInfo = "Wenn aktiviert, werden nur Dokumente gesucht, die vor weniger als 'Fällig in Tagen' fällig waren."
    , schedule = "Zeitplan"
    , scheduleClickForHelp = "Klicke für Hilfe"
    , scheduleInfo =
        "Gib an, wie oft und wann der Auftrag laufen soll. "
            ++ "Verwende englische 3-Buchstaben Wochentage. Entweder ein einzelner Wert, "
            ++ "eine Liste (wie `1,2,3`), eine Bereich (wie `1..3`) oder ein '*' (für alle) "
            ++ "ist mögich für jeden Teil."
    , connectionMissing = "Keine E-Mail-Verbindung definiert. Gehe zu den E-Mail-Einstellungen und füge eine hinzu."
    , invalidCalEvent = "Das Kalenderereignis ist nicht gültig."
    , remindDaysRequired = "'Fällig in Tagen' ist erforderlich."
    , recipientsRequired = "Mindestens ein Empfänger muss angegeben werden."
    , queryLabel = "Abfrage"
    , channelRequired = "Ein Versandkanal muss angegeben werden."
    , channelHeader = "Kanäle"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , calEventInput = Messages.Comp.CalEventInput.fr tz
    , httpError = Messages.Comp.HttpError.fr
    , channelForm = Messages.Comp.ChannelForm.fr
    , tagDropdown = Messages.Comp.TagDropdown.fr
    , channelType = Messages.Data.ChannelType.fr
    , channelRef = Messages.Comp.ChannelRefInput.fr
    , reallyDeleteTask = "Confirmer la suppression de cette tâche ?"
    , startOnce = "Lancer une une seule fois"
    , startTaskNow = "Démarrer cette tâche maintenant"
    , deleteThisTask = "Supprimer cette tâche"
    , enableDisable = "Activer ou désactiver cette tâche."
    , summary = "Résumé"
    , summaryInfo = "Lisible pour un humain, juste pour affichage"
    , tagsInclude = "Tags à inclure (and)"
    , tagsIncludeInfo = "Les documents doivent avoir tous les tags spécifiés ici."
    , tagsExclude = "Tags à exclure (or)"
    , tagsExcludeInfo = "Les documents ne doivent avoir aucun tag spécifié ici"
    , remindDaysLabel = "Jours de rappel"
    , remindDaysInfo = "Sélectionner les document avec un date d'échéance *plus petite que* `aujourd'hui+jours_restant`"
    , capOverdue = "Documents à échéance dépassée"
    , capOverdueInfo = "Si coché, seuls les documents avec une date d'échéance *supérieur à * `aujourd'hui - jours_restant` sont retenus."
    , schedule = "Programmation"
    , scheduleClickForHelp = "Cliquer ici pour l'aide"
    , scheduleInfo =
        "Spécifie quand et à quelle fréquence cette tâche doit se lancer."
            ++ "Utiliser les jours de la semaine à l'anglaise en 3 lettres. Soit une valeur simple, "
            ++ "une liste (ex: 1,2,3), un interval (ex: 1..3) ou  un '*' (pour ous) "
            ++ "est autorisé pour chaque partie."
    , connectionMissing = "Aucune connexion E-mail de configuré, aller dans Paramètres E-Mail pour en ajouter une."
    , invalidCalEvent = "L'événement du calendrier n'est pas valide"
    , remindDaysRequired = "Le nombre de jour de rappel est requis"
    , recipientsRequired = "Au moins un destinataire est requis."
    , queryLabel = "Requête"
    , channelRequired = "Un canal valide doit être entré."
    , channelHeader = "Canaux"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , calEventInput = Messages.Comp.CalEventInput.ja tz
    , httpError = Messages.Comp.HttpError.ja
    , channelForm = Messages.Comp.ChannelForm.ja
    , tagDropdown = Messages.Comp.TagDropdown.ja
    , channelType = Messages.Data.ChannelType.ja
    , channelRef = Messages.Comp.ChannelRefInput.ja
    , reallyDeleteTask = "この通知タスクを本当に削除しますか？"
    , startOnce = "一度だけ実行"
    , startTaskNow = "このタスクを今すぐ開始"
    , deleteThisTask = "このタスクを削除"
    , enableDisable = "このタスクを有効または無効にします。"
    , summary = "概要"
    , summaryInfo = "表示用の人間が読める名前"
    , tagsInclude = "含めるタグ (AND)"
    , tagsIncludeInfo = "アイテムにはここに指定されたすべてのタグが含まれている必要があります。"
    , tagsExclude = "除外するタグ (OR)"
    , tagsExcludeInfo = "アイテムにはここに指定されたタグが含まれていてはいけません。"
    , remindDaysLabel = "リマインド日数"
    , remindDaysInfo = "`today+remindDays` より*前の*期限のアイテムを選択"
    , capOverdue = "期限切れのアイテムをキャプチャ"
    , capOverdueInfo = "チェックを入れると、期限が `今日 - remindDays` より*大きい*アイテムのみが対象となります。"
    , schedule = "スケジュール"
    , scheduleClickForHelp = "ヘルプはこちらをクリック"
    , scheduleInfo =
        "このタスクを実行する頻度と時間を指定します。 "
            ++ "英語の3文字の曜日を使用します。単一の値、または "
            ++ "リスト（例：1,2,3）、範囲（例：1..3）、または「*」（すべてを意味する） "
            ++ "各パートに対して許可されます。"
    , connectionMissing = "E-Mail接続が設定されていません。E-Mail設定から追加してください。"
    , invalidCalEvent = "カレンダーイベントが無効です。"
    , remindDaysRequired = "Remind-Daysは必須項目です。"
    , recipientsRequired = "少なくとも1人の受信者が必要です。"
    , queryLabel = "クエリ"
    , channelRequired = "有効なチャンネルを指定してください。"
    , channelHeader = "チャンネル"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , calEventInput = Messages.Comp.CalEventInput.pt tz
    , httpError = Messages.Comp.HttpError.pt
    , channelForm = Messages.Comp.ChannelForm.pt
    , tagDropdown = Messages.Comp.TagDropdown.pt
    , channelType = Messages.Data.ChannelType.pt
    , channelRef = Messages.Comp.ChannelRefInput.pt
    , reallyDeleteTask = "Deseja realmente excluir esta tarefa de notificação?"
    , startOnce = "Executar uma vez"
    , startTaskNow = "Iniciar esta tarefa agora"
    , deleteThisTask = "Excluir esta tarefa"
    , enableDisable = "Ativar ou desativar esta tarefa."
    , summary = "Resumo"
    , summaryInfo = "Um nome legível para identificação, apenas para exibição"
    , tagsInclude = "Incluir etiquetas (e)"
    , tagsIncludeInfo = "Os itens devem ter todas as etiquetas especificadas aqui."
    , tagsExclude = "Excluir etiquetas (ou)"
    , tagsExcludeInfo = "Os itens não devem ter nenhuma etiqueta especificada aqui."
    , remindDaysLabel = "Dias do lembrete"
    , remindDaysInfo = "Selecionar itens com uma data de vencimento *menor que* `today+remindDays`"
    , capOverdue = "Limitar itens em atraso"
    , capOverdueInfo = "Se marcado, apenas itens com uma data de vencimento *maior que* `today - remindDays` são considerados."
    , schedule = "Agendamento"
    , scheduleClickForHelp = "Clique aqui para obter ajuda"
    , scheduleInfo =
        "Especifique a frequência e quando esta tarefa deve ser executada. "
            ++ "Use English 3-letter weekdays. Either a single value, "
            ++ "a list (ex. 1,2,3), a range (ex. 1..3) or a '*' (meaning all) "
            ++ "is allowed for each part."
    , connectionMissing = "Nenhuma conexão de e-mail configurada. Vá para as Configurações de e-mail para adicionar uma."
    , invalidCalEvent = "O evento do calendário não é válido."
    , remindDaysRequired = "Dias para lembrete é obrigatório."
    , recipientsRequired = "Pelo menos um destinatário é obrigatório."
    , queryLabel = "Consulta"
    , channelRequired = "Um canal válido deve ser informado."
    , channelHeader = "Canais"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , calEventInput = Messages.Comp.CalEventInput.zh tz
    , httpError = Messages.Comp.HttpError.zh
    , channelForm = Messages.Comp.ChannelForm.zh
    , tagDropdown = Messages.Comp.TagDropdown.zh
    , channelType = Messages.Data.ChannelType.zh
    , channelRef = Messages.Comp.ChannelRefInput.zh
    , reallyDeleteTask = "確定要刪除此通知任務嗎？"
    , startOnce = "立即執行一次"
    , startTaskNow = "立即開始此任務"
    , deleteThisTask = "刪除此任務"
    , enableDisable = "啟用或停用此任務。"
    , summary = "摘要"
    , summaryInfo = "易讀的名稱，僅供顯示"
    , tagsInclude = "包含標籤（AND）"
    , tagsIncludeInfo = "文件必須同時具有此處指定的所有標籤。"
    , tagsExclude = "排除標籤（OR）"
    , tagsExcludeInfo = "文件不得具有此處指定的任何標籤。"
    , remindDaysLabel = "提醒天數"
    , remindDaysInfo = "選取到期日*早於* `today+remindDays` 的文件"
    , capOverdue = "限制逾期文件範圍"
    , capOverdueInfo = "勾選後，僅考慮到期日*晚於* `today - remindDays` 的文件。"
    , schedule = "排程"
    , scheduleClickForHelp = "點擊這裡查看說明"
    , scheduleInfo =
        "指定此任務的執行頻率與時間。"
            ++ "星期請使用英文 3 字母縮寫。每個部分可填單一值、"
            ++ "清單（例如 1,2,3）、範圍（例如 1..3）或 '*'（表示全部），"
            ++ "皆可接受。"
    , connectionMissing = "尚未設定電子郵件連線。請前往電子郵件設定新增。"
    , invalidCalEvent = "行事曆事件無效。"
    , remindDaysRequired = "提醒天數為必填。"
    , recipientsRequired = "至少需要一位收件者。"
    , queryLabel = "查詢"
    , channelRequired = "必須提供有效的管道。"
    , channelHeader = "管道"
    }
