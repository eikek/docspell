{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.OrgManage exposing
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
import Messages.Comp.OrgForm
import Messages.Comp.OrgTable


type alias Texts =
    { basics : Messages.Basics.Texts
    , orgForm : Messages.Comp.OrgForm.Texts
    , orgTable : Messages.Comp.OrgTable.Texts
    , httpError : Http.Error -> String
    , newOrganization : String
    , createNewOrganization : String
    , reallyDeleteOrg : String
    , deleteThisOrg : String
    , correctFormErrors : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , orgForm = Messages.Comp.OrgForm.gb
    , orgTable = Messages.Comp.OrgTable.gb
    , httpError = Messages.Comp.HttpError.gb
    , newOrganization = "New Organization"
    , createNewOrganization = "Create a new organization"
    , reallyDeleteOrg = "Really delete this organization?"
    , deleteThisOrg = "Delete this organization"
    , correctFormErrors = "Please correct the errors in the form."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , orgForm = Messages.Comp.OrgForm.de
    , orgTable = Messages.Comp.OrgTable.de
    , httpError = Messages.Comp.HttpError.de
    , newOrganization = "Neue Organisation"
    , createNewOrganization = "Neue Organisation anlegen"
    , reallyDeleteOrg = "Die Organisation wirklich löschen?"
    , deleteThisOrg = "Organisation löschen"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , orgForm = Messages.Comp.OrgForm.fr
    , orgTable = Messages.Comp.OrgTable.fr
    , httpError = Messages.Comp.HttpError.fr
    , newOrganization = "Nouvelle organisation"
    , createNewOrganization = "Créer une nouvelle organisation"
    , reallyDeleteOrg = "Confirmer la suppression de cette organisation"
    , deleteThisOrg = "Supprimer cette organisation"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , orgForm = Messages.Comp.OrgForm.ja
    , orgTable = Messages.Comp.OrgTable.ja
    , httpError = Messages.Comp.HttpError.ja
    , newOrganization = "新しい組織"
    , createNewOrganization = "新しい組織を作成する"
    , reallyDeleteOrg = "本当にこの組織を削除しますか？"
    , deleteThisOrg = "この組織を削除"
    , correctFormErrors = "フォームの誤りを修正してください。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , orgForm = Messages.Comp.OrgForm.pt
    , orgTable = Messages.Comp.OrgTable.pt
    , httpError = Messages.Comp.HttpError.pt
    , newOrganization = "Nova organização"
    , createNewOrganization = "Criar uma nova organização"
    , reallyDeleteOrg = "Deseja realmente excluir esta organização?"
    , deleteThisOrg = "Excluir esta organização"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , orgForm = Messages.Comp.OrgForm.zh
    , orgTable = Messages.Comp.OrgTable.zh
    , httpError = Messages.Comp.HttpError.zh
    , newOrganization = "新增組織"
    , createNewOrganization = "建立新組織"
    , reallyDeleteOrg = "確定要刪除此組織嗎？"
    , deleteThisOrg = "刪除此組織"
    , correctFormErrors = "請修正表單中的錯誤。"
    }
