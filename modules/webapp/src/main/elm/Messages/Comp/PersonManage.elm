{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.PersonManage exposing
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
import Messages.Comp.PersonForm
import Messages.Comp.PersonTable


type alias Texts =
    { basics : Messages.Basics.Texts
    , personForm : Messages.Comp.PersonForm.Texts
    , personTable : Messages.Comp.PersonTable.Texts
    , httpError : Http.Error -> String
    , newPerson : String
    , createNewPerson : String
    , reallyDeletePerson : String
    , deleteThisPerson : String
    , correctFormErrors : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , personForm = Messages.Comp.PersonForm.gb
    , personTable = Messages.Comp.PersonTable.gb
    , httpError = Messages.Comp.HttpError.gb
    , newPerson = "New Person"
    , createNewPerson = "Create a new person"
    , reallyDeletePerson = "Really delete this person?"
    , deleteThisPerson = "Delete this person"
    , correctFormErrors = "Please correct the errors in the form."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , personForm = Messages.Comp.PersonForm.de
    , personTable = Messages.Comp.PersonTable.de
    , httpError = Messages.Comp.HttpError.de
    , newPerson = "Neue Person"
    , createNewPerson = "Neue Person anlegen"
    , reallyDeletePerson = "Die Person wirklich löschen?"
    , deleteThisPerson = "Person löschen"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , personForm = Messages.Comp.PersonForm.fr
    , personTable = Messages.Comp.PersonTable.fr
    , httpError = Messages.Comp.HttpError.fr
    , newPerson = "Nouvelle personne"
    , createNewPerson = "Créer une nouvelle personne"
    , reallyDeletePerson = "Confirmer la suppression de cette personne ?"
    , deleteThisPerson = "Supprimer cette personne"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , personForm = Messages.Comp.PersonForm.ja
    , personTable = Messages.Comp.PersonTable.ja
    , httpError = Messages.Comp.HttpError.ja
    , newPerson = "新規ユーザー"
    , createNewPerson = "新しいユーザーを作成"
    , reallyDeletePerson = "このユーザーを本当に削除しますか？"
    , deleteThisPerson = "このユーザーを削除"
    , correctFormErrors = "フォームの入力内容を修正してください。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , personForm = Messages.Comp.PersonForm.pt
    , personTable = Messages.Comp.PersonTable.pt
    , httpError = Messages.Comp.HttpError.pt
    , newPerson = "Nova pessoa"
    , createNewPerson = "Criar uma nova pessoa"
    , reallyDeletePerson = "Realmente excluir esta pessoa?"
    , deleteThisPerson = "Excluir esta pessoa"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , personForm = Messages.Comp.PersonForm.zh
    , personTable = Messages.Comp.PersonTable.zh
    , httpError = Messages.Comp.HttpError.zh
    , newPerson = "新增人員"
    , createNewPerson = "建立新人員"
    , reallyDeletePerson = "確定要刪除此人員嗎？"
    , deleteThisPerson = "刪除此人員"
    , correctFormErrors = "請修正表單中的錯誤。"
    }
