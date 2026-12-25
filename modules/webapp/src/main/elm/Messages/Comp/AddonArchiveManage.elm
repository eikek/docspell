{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.AddonArchiveManage exposing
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
import Messages.Comp.AddonArchiveForm
import Messages.Comp.AddonArchiveTable
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , addonArchiveTable : Messages.Comp.AddonArchiveTable.Texts
    , addonArchiveForm : Messages.Comp.AddonArchiveForm.Texts
    , httpError : Http.Error -> String
    , newAddonArchive : String
    , reallyDeleteAddonArchive : String
    , createNewAddonArchive : String
    , deleteThisAddonArchive : String
    , correctFormErrors : String
    , installNow : String
    , updateNow : String
    , description : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , addonArchiveTable = Messages.Comp.AddonArchiveTable.gb
    , addonArchiveForm = Messages.Comp.AddonArchiveForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , newAddonArchive = "New Addon"
    , reallyDeleteAddonArchive = "Really delete this Addon?"
    , createNewAddonArchive = "Install new Addon"
    , deleteThisAddonArchive = "Delete this Addon"
    , correctFormErrors = "Please correct the errors in the form."
    , installNow = "Install Addon"
    , updateNow = "Update Addon"
    , description = "Description"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , addonArchiveTable = Messages.Comp.AddonArchiveTable.de
    , addonArchiveForm = Messages.Comp.AddonArchiveForm.de
    , httpError = Messages.Comp.HttpError.de
    , newAddonArchive = "Neues Addon"
    , reallyDeleteAddonArchive = "Dieses Addon wirklich entfernen?"
    , createNewAddonArchive = "Neues Addon installieren"
    , deleteThisAddonArchive = "Addon löschen"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    , installNow = "Addon Installieren"
    , updateNow = "Addon aktualisieren"
    , description = "Beschreibung"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , addonArchiveTable = Messages.Comp.AddonArchiveTable.fr
    , addonArchiveForm = Messages.Comp.AddonArchiveForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , newAddonArchive = "Nouveau favori"
    , reallyDeleteAddonArchive = "Confirmer la suppression de ce favori ?"
    , createNewAddonArchive = "Créer un nouveau favori"
    , deleteThisAddonArchive = "Supprimer ce favori"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire"
    , installNow = "Installation de l'addon"
    , updateNow = "Actualiser l'addon"
    , description = "Description"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , addonArchiveTable = Messages.Comp.AddonArchiveTable.ja
    , addonArchiveForm = Messages.Comp.AddonArchiveForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , newAddonArchive = "新しいアドオン"
    , reallyDeleteAddonArchive = "このアドオンを本当に削除しますか？"
    , createNewAddonArchive = "新しいアドオンをインストール"
    , deleteThisAddonArchive = "このアドオンを削除"
    , correctFormErrors = "フォーム内のエラーを修正してください。"
    , installNow = "アドオンをインストール"
    , updateNow = "アドオンを更新"
    , description = "説明"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , addonArchiveTable = Messages.Comp.AddonArchiveTable.pt
    , addonArchiveForm = Messages.Comp.AddonArchiveForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , newAddonArchive = "Novo addon"
    , reallyDeleteAddonArchive = "Deseja realmente excluir este addon?"
    , createNewAddonArchive = "Instalar novo addon"
    , deleteThisAddonArchive = "Excluir este addon"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    , installNow = "Instalar addon"
    , updateNow = "Atualizar addon"
    , description = "Descrição"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , addonArchiveTable = Messages.Comp.AddonArchiveTable.zh
    , addonArchiveForm = Messages.Comp.AddonArchiveForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , newAddonArchive = "新增附加元件"
    , reallyDeleteAddonArchive = "確定要刪除此附加元件嗎？"
    , createNewAddonArchive = "安裝新附加元件"
    , deleteThisAddonArchive = "刪除此附加元件"
    , correctFormErrors = "請修正表單中的錯誤。"
    , installNow = "安裝附加元件"
    , updateNow = "更新附加元件"
    , description = "說明"
    }
