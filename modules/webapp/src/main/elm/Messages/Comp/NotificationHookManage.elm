{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.NotificationHookManage exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    )

import Http
import Messages.Basics
import Messages.Comp.HttpError
import Messages.Comp.NotificationHookForm
import Messages.Comp.NotificationHookTable
import Messages.Data.ChannelType


type alias Texts =
    { basics : Messages.Basics.Texts
    , notificationForm : Messages.Comp.NotificationHookForm.Texts
    , notificationTable : Messages.Comp.NotificationHookTable.Texts
    , httpError : Http.Error -> String
    , channelType : Messages.Data.ChannelType.Texts
    , newHook : String
    , httpRequest : String
    , hookCreated : String
    , hookUpdated : String
    , hookStarted : String
    , hookDeleted : String
    , deleteThisHook : String
    , reallyDeleteHook : String
    , formInvalid : String
    , invalidJsonFilter : String -> String
    , updateWebhook : String
    , addWebhook : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , notificationForm = Messages.Comp.NotificationHookForm.gb
    , notificationTable = Messages.Comp.NotificationHookTable.gb
    , httpError = Messages.Comp.HttpError.gb
    , channelType = Messages.Data.ChannelType.gb
    , newHook = "New Webhook"
    , httpRequest = "HTTP Request"
    , hookCreated = "Webhook created"
    , hookUpdated = "Webhook updated"
    , hookStarted = "Webhook executed"
    , hookDeleted = "Webhook deleted"
    , deleteThisHook = "Delete this webhook"
    , reallyDeleteHook = "Really delete this webhook?"
    , formInvalid = "Please fill in all required fields"
    , invalidJsonFilter = \m -> "Event filter invalid: " ++ m
    , updateWebhook = "Update webhook"
    , addWebhook = "Add new webhook"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , notificationForm = Messages.Comp.NotificationHookForm.de
    , notificationTable = Messages.Comp.NotificationHookTable.de
    , httpError = Messages.Comp.HttpError.de
    , channelType = Messages.Data.ChannelType.de
    , newHook = "Neuer Webhook"
    , httpRequest = "HTTP Request"
    , hookCreated = "Webhook erstellt"
    , hookUpdated = "Webhook aktualisiert"
    , hookStarted = "Webhook ausgeführt"
    , hookDeleted = "Webhook gelöscht"
    , deleteThisHook = "Diesen Webhook löschen"
    , reallyDeleteHook = "Den webhook wirklich löschen?"
    , formInvalid = "Bitte alle erforderlichen Felder ausfüllen"
    , invalidJsonFilter = \m -> "Ereignisfilter ist falsch: " ++ m
    , updateWebhook = "Webhook aktualisieren"
    , addWebhook = "Neuen Webhook hinzufügen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , notificationForm = Messages.Comp.NotificationHookForm.fr
    , notificationTable = Messages.Comp.NotificationHookTable.fr
    , httpError = Messages.Comp.HttpError.fr
    , channelType = Messages.Data.ChannelType.fr
    , newHook = "Nouveau webhook"
    , httpRequest = "Requête HTTP"
    , hookCreated = "Webhook créé"
    , hookUpdated = "Webhook mis à jour"
    , hookStarted = "Webhook démarré"
    , hookDeleted = "Webhook supprimé"
    , deleteThisHook = "Supprimer ce webhook"
    , reallyDeleteHook = "Confirmer la suppression de ce webhook ?"
    , formInvalid = "Veuillez remplir tous les champs requis"
    , invalidJsonFilter = \m -> "Filtre d'événement invalide " ++ m
    , updateWebhook = "Mettre à jour le webhook"
    , addWebhook = "Ajouter un webhook"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , notificationForm = Messages.Comp.NotificationHookForm.ja
    , notificationTable = Messages.Comp.NotificationHookTable.ja
    , httpError = Messages.Comp.HttpError.ja
    , channelType = Messages.Data.ChannelType.ja
    , newHook = "新しいWebhook"
    , httpRequest = "HTTPリクエスト"
    , hookCreated = "Webhookを作成しました"
    , hookUpdated = "Webhookを更新しました"
    , hookStarted = "Webhookを実行しました"
    , hookDeleted = "Webhookを削除しました"
    , deleteThisHook = "このWebhookを削除する"
    , reallyDeleteHook = "本当にこのWebhookを削除しますか？"
    , formInvalid = "必須項目をすべて入力してください"
    , invalidJsonFilter = \m -> "Event filter invalid: " ++ m
    , updateWebhook = "Webhookを更新"
    , addWebhook = "新しいWebhookを追加"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , notificationForm = Messages.Comp.NotificationHookForm.pt
    , notificationTable = Messages.Comp.NotificationHookTable.pt
    , httpError = Messages.Comp.HttpError.pt
    , channelType = Messages.Data.ChannelType.pt
    , newHook = "Novo webhook"
    , httpRequest = "Requisição HTTP"
    , hookCreated = "Webhook criado"
    , hookUpdated = "Webhook atualizado"
    , hookStarted = "Webhook executado"
    , hookDeleted = "Webhook excluído"
    , deleteThisHook = "Excluir este webhook"
    , reallyDeleteHook = "Realmente excluir este webhook?"
    , formInvalid = "Por favor, preencha todos os campos obrigatórios"
    , invalidJsonFilter = \m -> "Filtro de evento inválido: " ++ m
    , updateWebhook = "Atualizar webhook"
    , addWebhook = "Adicionar novo webhook"
    }
