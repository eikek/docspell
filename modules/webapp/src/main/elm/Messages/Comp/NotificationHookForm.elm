{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.NotificationHookForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.EventType exposing (EventType)
import Messages.Basics
import Messages.Comp.ChannelRefInput
import Messages.Comp.EventSample
import Messages.Data.EventType


type alias Texts =
    { basics : Messages.Basics.Texts
    , channelRef : Messages.Comp.ChannelRefInput.Texts
    , eventType : EventType -> Messages.Data.EventType.Texts
    , eventSample : Messages.Comp.EventSample.Texts
    , channelHeader : String
    , enableDisable : String
    , eventsInfo : String
    , selectEvents : String
    , events : String
    , samplePayload : String
    , toggleAllEvents : String
    , eventFilter : String
    , eventFilterInfo : String
    , eventFilterClickForHelp : String
    , jsonPayload : String
    , messagePayload : String
    , payloadInfo : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , channelRef = Messages.Comp.ChannelRefInput.gb
    , eventType = Messages.Data.EventType.gb
    , eventSample = Messages.Comp.EventSample.gb
    , channelHeader = "Select channels"
    , enableDisable = "Enabled / Disabled"
    , eventsInfo = "Select events that trigger this webhook"
    , selectEvents = "Select…"
    , events = "Events"
    , samplePayload = "Sample Payload"
    , toggleAllEvents = "Notify on all events"
    , eventFilter = "Event Filter Expression"
    , eventFilterInfo = "Optional specify an expression to filter events based on their JSON structure."
    , eventFilterClickForHelp = "Click here for help"
    , jsonPayload = "JSON"
    , messagePayload = "Message"
    , payloadInfo = "Message payloads are sent to gotify, email and matrix. The JSON is sent to http channel."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , channelRef = Messages.Comp.ChannelRefInput.de
    , eventType = Messages.Data.EventType.de
    , eventSample = Messages.Comp.EventSample.de
    , channelHeader = "Kanäle"
    , enableDisable = "Aktiviert / Deaktivert"
    , eventsInfo = "Wähle die Ereignisse, die diesen webhook auslösen"
    , selectEvents = "Wähle…"
    , events = "Ereignisse"
    , samplePayload = "Beispieldaten"
    , toggleAllEvents = "Bei allen Ereignissen"
    , eventFilter = "Ereignisfilter"
    , eventFilterInfo = "Optionaler Ausdruck zum filtern von Ereignissen auf Basis ihrer JSON Struktur."
    , eventFilterClickForHelp = "Klicke für Hilfe"
    , jsonPayload = "JSON"
    , messagePayload = "Nachricht"
    , payloadInfo = "Es werden abhängig vom Kanal JSON oder Nachricht-Formate versendet. Der HTTP Kanal empfängt nur JSON, an die anderen wird das Nachrichtformat gesendet."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , channelRef = Messages.Comp.ChannelRefInput.fr
    , eventType = Messages.Data.EventType.fr
    , eventSample = Messages.Comp.EventSample.fr
    , channelHeader = "Sélectionner les canaux"
    , enableDisable = "Activé / Désactivé"
    , eventsInfo = "Sélectionner un événement que déclenche ce webhook"
    , selectEvents = "Sélectionner..."
    , events = "Événements"
    , samplePayload = "Aperçu du contenu envoyé"
    , toggleAllEvents = "Notifier pour les événements"
    , eventFilter = "Expression de filtre des événements"
    , eventFilterInfo = "Spécifier (optionnel) une expression pour filtrer les événements selon leur structure JSON"
    , eventFilterClickForHelp = "Cliquer pour l'aide"
    , jsonPayload = "JSON"
    , messagePayload = "Message"
    , payloadInfo = "Les messages sont envoyés à gotify, email and matrix. Le JSON est envoyé au canal HTTP."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , channelRef = Messages.Comp.ChannelRefInput.ja
    , eventType = Messages.Data.EventType.ja
    , eventSample = Messages.Comp.EventSample.ja
    , channelHeader = "チャンネルを選択"
    , enableDisable = "有効 / 無効"
    , eventsInfo = "このWebhookをトリガーするイベントを選択してください"
    , selectEvents = "選択…"
    , events = "イベント"
    , samplePayload = "サンプルペイロード"
    , toggleAllEvents = "すべてのイベントで通知"
    , eventFilter = "イベントフィルター式"
    , eventFilterInfo = "JSON構造に基づいてイベントをフィルタリングするための式を任意に指定できます。"
    , eventFilterClickForHelp = "ヘルプはこちらをクリック"
    , jsonPayload = "JSON"
    , messagePayload = "メッセージ"
    , payloadInfo = "メッセージペイロードはgotify、メール、matrixに送信されます。JSONはhttpチャンネルに送信されます。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , channelRef = Messages.Comp.ChannelRefInput.pt
    , eventType = Messages.Data.EventType.pt
    , eventSample = Messages.Comp.EventSample.pt
    , channelHeader = "Selecionar canais"
    , enableDisable = "Ativado / Desativado"
    , eventsInfo = "Selecione os eventos que acionam este webhook"
    , selectEvents = "Selecionar…"
    , events = "Eventos"
    , samplePayload = "Exemplo de payload"
    , toggleAllEvents = "Notificar em todos os eventos"
    , eventFilter = "Expressão de filtro de eventos"
    , eventFilterInfo = "Opcionalmente, especifique uma expressão para filtrar eventos com base na sua estrutura JSON."
    , eventFilterClickForHelp = "Clique aqui para obter ajuda"
    , jsonPayload = "JSON"
    , messagePayload = "Mensagem"
    , payloadInfo = "Payloads de mensagem são enviados para gotify, e-mail e matrix. O JSON é enviado para o canal http."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , channelRef = Messages.Comp.ChannelRefInput.zh
    , eventType = Messages.Data.EventType.zh
    , eventSample = Messages.Comp.EventSample.zh
    , channelHeader = "選擇管道"
    , enableDisable = "已啟用／已停用"
    , eventsInfo = "選擇觸發此 Webhook 的事件"
    , selectEvents = "選擇…"
    , events = "事件"
    , samplePayload = "範例內容"
    , toggleAllEvents = "所有事件皆通知"
    , eventFilter = "事件篩選運算式"
    , eventFilterInfo = "可選擇指定運算式，依事件的 JSON 結構進行篩選。"
    , eventFilterClickForHelp = "點擊這裡查看說明"
    , jsonPayload = "JSON"
    , messagePayload = "訊息"
    , payloadInfo = "訊息內容會傳送至 Gotify、電子郵件與 Matrix；JSON 則傳送至 HTTP 管道。"
    }
