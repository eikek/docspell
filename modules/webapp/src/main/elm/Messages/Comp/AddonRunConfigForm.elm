{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.AddonRunConfigForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Messages.Basics
import Messages.Comp.CalEventInput


type alias Texts =
    { basics : Messages.Basics.Texts
    , calEventInput : Messages.Comp.CalEventInput.Texts
    , enableDisable : String
    , chooseName : String
    , impersonateUser : String
    , triggerRun : String
    , schedule : String
    , addons : String
    , includedAddons : String
    , add : String
    , readMore : String
    , readLess : String
    , arguments : String
    , update : String
    , argumentsUpdated : String
    , configureTitle : String
    , configureLabel : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , calEventInput = Messages.Comp.CalEventInput.gb tz
    , enableDisable = "Enable or disable this run configuration."
    , chooseName = "Choose a name…"
    , impersonateUser = "Run on behalf of user"
    , triggerRun = "Trigger Run"
    , schedule = "Schedule"
    , addons = "Addons"
    , includedAddons = "Included addons"
    , add = "Add"
    , readMore = "Read more"
    , readLess = "Read less"
    , arguments = "Arguments"
    , update = "Update"
    , argumentsUpdated = "Arguments updated"
    , configureTitle = "Configure this addon"
    , configureLabel = "Configure"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , calEventInput = Messages.Comp.CalEventInput.de tz
    , enableDisable = "Konfiguration aktivieren oder deaktivieren"
    , chooseName = "Name der Konfiguration…"
    , impersonateUser = "Als Benutzer ausführen"
    , triggerRun = "Auslöser"
    , schedule = "Zeitplan"
    , addons = "Addons"
    , includedAddons = "Gewählte Addons"
    , add = "Hinzufügen"
    , readMore = "Mehr"
    , readLess = "Weniger"
    , arguments = "Argumente"
    , update = "Aktualisieren"
    , argumentsUpdated = "Argumente aktualisiert"
    , configureTitle = "Konfiguriere dieses Addon"
    , configureLabel = "Konfigurieren"
    }



-- TODO: translate-fr


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , calEventInput = Messages.Comp.CalEventInput.fr tz
    , enableDisable = "Activer ou désactiver cette tâche."
    , chooseName = "Choose a name…"
    , impersonateUser = "Impersonate user"
    , triggerRun = "Trigger Run"
    , schedule = "Programmation"
    , addons = "Addons"
    , includedAddons = "Included addons"
    , add = "Ajouter"
    , readMore = "Read more"
    , readLess = "Read less"
    , arguments = "Arguments"
    , update = "Update"
    , argumentsUpdated = "Arguments updated"
    , configureTitle = "Configure this addon"
    , configureLabel = "Configure"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , calEventInput = Messages.Comp.CalEventInput.ja tz
    , enableDisable = "この実行構成を有効または無効にします。"
    , chooseName = "名前を選択…"
    , impersonateUser = "ユーザーの代わりに実行"
    , triggerRun = "実行"
    , schedule = "スケジュール"
    , addons = "アドオン"
    , includedAddons = "含まれるアドオン"
    , add = "追加"
    , readMore = "もっと見る"
    , readLess = "表示を減らす"
    , arguments = "引数"
    , update = "更新"
    , argumentsUpdated = "引数を更新しました"
    , configureTitle = "このアドオンを設定する"
    , configureLabel = "設定"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , calEventInput = Messages.Comp.CalEventInput.pt tz
    , enableDisable = "Ative ou desative esta configuração de execução."
    , chooseName = "Escolha um nome…"
    , impersonateUser = "Executar em nome do usuário"
    , triggerRun = "Disparar execução"
    , schedule = "Agendamento"
    , addons = "Addons"
    , includedAddons = "Addons incluídos"
    , add = "Adicionar"
    , readMore = "Ler mais"
    , readLess = "Ler menos"
    , arguments = "Argumentos"
    , update = "Atualizar"
    , argumentsUpdated = "Argumentos atualizados"
    , configureTitle = "Configurar este complemento"
    , configureLabel = "Configurar"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , calEventInput = Messages.Comp.CalEventInput.zh tz
    , enableDisable = "啟用或停用此執行設定。"
    , chooseName = "選擇名稱…"
    , impersonateUser = "以使用者身分執行"
    , triggerRun = "觸發執行"
    , schedule = "排程"
    , addons = "附加元件"
    , includedAddons = "包含的附加元件"
    , add = "新增"
    , readMore = "顯示更多"
    , readLess = "顯示較少"
    , arguments = "參數"
    , update = "更新"
    , argumentsUpdated = "參數已更新"
    , configureTitle = "設定此附加元件"
    , configureLabel = "設定"
    }
