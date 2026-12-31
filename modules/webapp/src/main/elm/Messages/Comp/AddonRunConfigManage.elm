{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.AddonRunConfigManage exposing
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
import Messages.Comp.AddonRunConfigForm
import Messages.Comp.AddonRunConfigTable
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , addonArchiveTable : Messages.Comp.AddonRunConfigTable.Texts
    , addonArchiveForm : Messages.Comp.AddonRunConfigForm.Texts
    , httpError : Http.Error -> String
    , newAddonRunConfig : String
    , reallyDeleteAddonRunConfig : String
    , createNewAddonRunConfig : String
    , deleteThisAddonRunConfig : String
    , correctFormErrors : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , addonArchiveTable = Messages.Comp.AddonRunConfigTable.gb
    , addonArchiveForm = Messages.Comp.AddonRunConfigForm.gb tz
    , httpError = Messages.Comp.HttpError.gb
    , newAddonRunConfig = "New"
    , reallyDeleteAddonRunConfig = "Really delete this run config?"
    , createNewAddonRunConfig = "Create a new run configuration"
    , deleteThisAddonRunConfig = "Delete this run configuration"
    , correctFormErrors = "Please correct the errors in the form."
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , addonArchiveTable = Messages.Comp.AddonRunConfigTable.de
    , addonArchiveForm = Messages.Comp.AddonRunConfigForm.de tz
    , httpError = Messages.Comp.HttpError.de
    , newAddonRunConfig = "Neu"
    , reallyDeleteAddonRunConfig = "Dieses Konfiguration wirklich entfernen?"
    , createNewAddonRunConfig = "Neue Run-Konfiguration erstellen"
    , deleteThisAddonRunConfig = "Run-Konfiguration löschen"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    }



--- TODO translate-fr


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , addonArchiveTable = Messages.Comp.AddonRunConfigTable.fr
    , addonArchiveForm = Messages.Comp.AddonRunConfigForm.fr tz
    , httpError = Messages.Comp.HttpError.fr
    , newAddonRunConfig = "Nouveau favori"
    , reallyDeleteAddonRunConfig = "Confirmer la suppression de ce favori ?"
    , createNewAddonRunConfig = "Créer un nouveau favori"
    , deleteThisAddonRunConfig = "Supprimer ce favori"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , addonArchiveTable = Messages.Comp.AddonRunConfigTable.ja
    , addonArchiveForm = Messages.Comp.AddonRunConfigForm.ja tz
    , httpError = Messages.Comp.HttpError.ja
    , newAddonRunConfig = "新規"
    , reallyDeleteAddonRunConfig = "この実行設定を本当に削除しますか？"
    , createNewAddonRunConfig = "新しい実行設定を作成"
    , deleteThisAddonRunConfig = "この実行構成を削除"
    , correctFormErrors = "フォームの誤りを修正してください。"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , addonArchiveTable = Messages.Comp.AddonRunConfigTable.pt
    , addonArchiveForm = Messages.Comp.AddonRunConfigForm.pt tz
    , httpError = Messages.Comp.HttpError.pt
    , newAddonRunConfig = "Novo"
    , reallyDeleteAddonRunConfig = "Deseja realmente excluir esta configuração de execução?"
    , createNewAddonRunConfig = "Criar uma nova configuração de execução"
    , deleteThisAddonRunConfig = "Excluir esta configuração de execução"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , addonArchiveTable = Messages.Comp.AddonRunConfigTable.zh
    , addonArchiveForm = Messages.Comp.AddonRunConfigForm.zh tz
    , httpError = Messages.Comp.HttpError.zh
    , newAddonRunConfig = "新增"
    , reallyDeleteAddonRunConfig = "確定要刪除此執行設定嗎？"
    , createNewAddonRunConfig = "建立新的執行設定"
    , deleteThisAddonRunConfig = "刪除此執行設定"
    , correctFormErrors = "請修正表單中的錯誤。"
    }
