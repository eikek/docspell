{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.UiSettingsManage exposing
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
import Messages.Comp.HttpError
import Messages.Comp.UiSettingsForm
import Messages.Data.AccountScope


type alias Texts =
    { basics : Messages.Basics.Texts
    , uiSettingsForm : Messages.Comp.UiSettingsForm.Texts
    , accountScope : Messages.Data.AccountScope.Texts
    , saveSettings : String
    , settingsUnchanged : String
    , settingsSaved : String
    , unknownSaveError : String
    , httpError : Http.Error -> String
    , userHeader : String
    , userInfo : String
    , collectiveHeader : String
    , collectiveInfo : String
    , expandCollapse : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , uiSettingsForm = Messages.Comp.UiSettingsForm.gb
    , accountScope = Messages.Data.AccountScope.gb
    , saveSettings = "Save settings"
    , settingsUnchanged = "Settings unchanged or invalid."
    , settingsSaved = "Settings saved."
    , unknownSaveError = "Unknown error while trying to save settings."
    , httpError = Messages.Comp.HttpError.gb
    , userHeader = "Personal settings"
    , userInfo = "Your personal settings override those of the collective. On reset, settings are taken from the collective settings."
    , collectiveHeader = "Collective settings"
    , collectiveInfo = "These settings apply to all users, unless overridden by personal ones. A reset loads the provided default values of the application."
    , expandCollapse = "Expand/collapse all"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , uiSettingsForm = Messages.Comp.UiSettingsForm.de
    , accountScope = Messages.Data.AccountScope.de
    , saveSettings = "Einstellungen speichern"
    , settingsUnchanged = "Einstellungen nicht verändert oder ungültig."
    , settingsSaved = "Einstellungen gespeichert"
    , unknownSaveError = "Unbekannter Fehler beim Speichern der Einstellungen."
    , httpError = Messages.Comp.HttpError.de
    , userHeader = "Persönliche Einstellungen"
    , userInfo = "Die persönlichen Einstellungen überschreiben die des Kollektivs. Wenn Einstellungen zurückgesetzt werden, gelten automatisch die Werte des Kollektivs."
    , collectiveHeader = "Kollektiv Einstellungen"
    , collectiveInfo = "Diese Einstellungen sind für alle Benutzer, können aber in den persönlichen Einstellungen überschrieben werden. Durch ein Zurücksetzen erhält man die bereitgestellten Standardwerte der Anwendung."
    , expandCollapse = "Alle ein-/ausklappen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , uiSettingsForm = Messages.Comp.UiSettingsForm.fr
    , accountScope = Messages.Data.AccountScope.fr
    , saveSettings = "Enregistrer les paramètres"
    , settingsUnchanged = "Paramètres inchangés ou invalides."
    , settingsSaved = "Paramètres enregistrés."
    , unknownSaveError = "Erreur inconnue lors de l'enregistrement des paramètres."
    , httpError = Messages.Comp.HttpError.fr
    , userHeader = "Paramètres personnels"
    , userInfo = "Les paramètres personnels écrasent ceux du groupe. En cas de remise à zéro, ceux du groupe sont utilisés."
    , collectiveHeader = "Paramètres de groupe"
    , collectiveInfo = "Ces paramètres s'appliquent à tous les utilisateurs à moins d'être écrasés par les paramètres personnels. En cas de remise à zéro, les paramètres par défaut de l'application sont utilisés."
    , expandCollapse = "Étendre/Réduire tout"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , uiSettingsForm = Messages.Comp.UiSettingsForm.ja
    , accountScope = Messages.Data.AccountScope.ja
    , saveSettings = "設定を保存"
    , settingsUnchanged = "設定が変更されていないか、無効です。"
    , settingsSaved = "設定を保存しました。"
    , unknownSaveError = "設定の保存中に不明なエラーが発生しました。"
    , httpError = Messages.Comp.HttpError.ja
    , userHeader = "個人設定"
    , userInfo = "個人の設定は組織の設定よりも優先されます。リセットすると、組織の設定が適用されます。"
    , collectiveHeader = "組織設定"
    , collectiveInfo = "これらの設定はすべてのユーザーに適用されます（個人の設定で上書きされている場合を除く）。リセットすると、アプリケーションのデフォルト値が読み込まれます。"
    , expandCollapse = "すべて展開/折りたたみ"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , uiSettingsForm = Messages.Comp.UiSettingsForm.pt
    , accountScope = Messages.Data.AccountScope.pt
    , saveSettings = "Salvar configurações"
    , settingsUnchanged = "Configurações inalteradas ou inválidas."
    , settingsSaved = "Configurações salvas."
    , unknownSaveError = "Erro desconhecido ao tentar salvar as configurações."
    , httpError = Messages.Comp.HttpError.pt
    , userHeader = "Configurações pessoais"
    , userInfo = "Suas configurações pessoais se sobrepõem às do coletivo. Ao redefinir, as configurações são restauradas a partir das configurações do coletivo."
    , collectiveHeader = "Configurações do coletivo"
    , collectiveInfo = "Estas configurações se aplicam a todos os usuários, a menos que sejam sobrepostas por configurações pessoais. A redefinição carrega os valores padrão fornecidos pelo aplicativo."
    , expandCollapse = "Expandir/recolher tudo"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , uiSettingsForm = Messages.Comp.UiSettingsForm.zh
    , accountScope = Messages.Data.AccountScope.zh
    , saveSettings = "儲存設定"
    , settingsUnchanged = "設定未變更或無效。"
    , settingsSaved = "設定已儲存。"
    , unknownSaveError = "儲存設定時發生未知錯誤。"
    , httpError = Messages.Comp.HttpError.zh
    , userHeader = "個人設定"
    , userInfo = "您的個人設定會覆寫群組設定。重設後，設定將取自群組設定。"
    , collectiveHeader = "群組設定"
    , collectiveInfo = "這些設定適用於所有使用者，除非被個人設定覆寫。重設會載入應用程式提供的預設值。"
    , expandCollapse = "展開／收合全部"
    }
