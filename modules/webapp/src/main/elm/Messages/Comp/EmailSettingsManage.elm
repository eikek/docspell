{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.EmailSettingsManage exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Http
import Messages.Basics
import Messages.Comp.EmailSettingsForm
import Messages.Comp.EmailSettingsTable
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , settingsForm : Messages.Comp.EmailSettingsForm.Texts
    , settingsTable : Messages.Comp.EmailSettingsTable.Texts
    , httpError : Http.Error -> String
    , newSettings : String
    , addNewSmtpSettings : String
    , reallyDeleteConnection : String
    , deleteThisEntry : String
    , fillRequiredFields : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , settingsForm = Messages.Comp.EmailSettingsForm.gb
    , settingsTable = Messages.Comp.EmailSettingsTable.gb
    , httpError = Messages.Comp.HttpError.gb
    , newSettings = "New connection"
    , addNewSmtpSettings = "Add new SMTP settings"
    , reallyDeleteConnection = "Really delete these connection?"
    , deleteThisEntry = "Delete this connection"
    , fillRequiredFields = "Please fill required fields."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , settingsForm = Messages.Comp.EmailSettingsForm.de
    , settingsTable = Messages.Comp.EmailSettingsTable.de
    , httpError = Messages.Comp.HttpError.de
    , newSettings = "Neue Verbindung"
    , addNewSmtpSettings = "Neue SMTP-Einstellungen hinzufügen"
    , reallyDeleteConnection = "Diese Verbindung wirklich löschen?"
    , deleteThisEntry = "Verbindung löschen"
    , fillRequiredFields = "Bitte die erforderlichen Felder ausfüllen."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , settingsForm = Messages.Comp.EmailSettingsForm.fr
    , settingsTable = Messages.Comp.EmailSettingsTable.fr
    , httpError = Messages.Comp.HttpError.fr
    , newSettings = "Nouvelle Connexion"
    , addNewSmtpSettings = "Ajouter un serveur SMTP"
    , reallyDeleteConnection = "Confirmer la suppression de cette connexion ?"
    , deleteThisEntry = "Supprimer cette connexion"
    , fillRequiredFields = "Veuillez compléter les champs requis."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , settingsForm = Messages.Comp.EmailSettingsForm.ja
    , settingsTable = Messages.Comp.EmailSettingsTable.ja
    , httpError = Messages.Comp.HttpError.ja
    , newSettings = "新規接続"
    , addNewSmtpSettings = "新しいSMTP設定を追加"
    , reallyDeleteConnection = "本当にこの接続を削除しますか？"
    , deleteThisEntry = "この接続を削除"
    , fillRequiredFields = "必須項目を入力してください。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , settingsForm = Messages.Comp.EmailSettingsForm.pt
    , settingsTable = Messages.Comp.EmailSettingsTable.pt
    , httpError = Messages.Comp.HttpError.pt
    , newSettings = "Nova conexão"
    , addNewSmtpSettings = "Adicionar novas configurações de SMTP"
    , reallyDeleteConnection = "Realmente excluir esta conexão?"
    , deleteThisEntry = "Excluir esta conexão"
    , fillRequiredFields = "Por favor, preencha os campos obrigatórios."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , settingsForm = Messages.Comp.EmailSettingsForm.zh
    , settingsTable = Messages.Comp.EmailSettingsTable.zh
    , httpError = Messages.Comp.HttpError.zh
    , newSettings = "新增連線"
    , addNewSmtpSettings = "新增 SMTP 設定"
    , reallyDeleteConnection = "確定要刪除此連線嗎？"
    , deleteThisEntry = "刪除此連線"
    , fillRequiredFields = "請填寫必填欄位。"
    }
