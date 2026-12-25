{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.EquipmentManage exposing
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
import Messages.Comp.EquipmentForm
import Messages.Comp.EquipmentTable
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , equipmentTable : Messages.Comp.EquipmentTable.Texts
    , equipmentForm : Messages.Comp.EquipmentForm.Texts
    , httpError : Http.Error -> String
    , createNewEquipment : String
    , newEquipment : String
    , reallyDeleteEquipment : String
    , deleteThisEquipment : String
    , correctFormErrors : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , equipmentTable = Messages.Comp.EquipmentTable.gb
    , equipmentForm = Messages.Comp.EquipmentForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , createNewEquipment = "Create a new equipment"
    , newEquipment = "New Equipment"
    , reallyDeleteEquipment = "Really delete this equipment?"
    , deleteThisEquipment = "Delete this equipment"
    , correctFormErrors = "Please correct the errors in the form."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , equipmentTable = Messages.Comp.EquipmentTable.de
    , equipmentForm = Messages.Comp.EquipmentForm.de
    , httpError = Messages.Comp.HttpError.de
    , createNewEquipment = "Neue Ausstattung anlegen"
    , newEquipment = "Neue Ausstattung"
    , reallyDeleteEquipment = "Diese Ausstattung wirklich löschen?"
    , deleteThisEquipment = "Ausstattung löschen"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , equipmentTable = Messages.Comp.EquipmentTable.fr
    , equipmentForm = Messages.Comp.EquipmentForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , createNewEquipment = "Créer un nouvel équipement"
    , newEquipment = "Nouvel équipement"
    , reallyDeleteEquipment = "Confirmer la suppression de l'équipement ?"
    , deleteThisEquipment = "Supprimer cet équipement"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , equipmentTable = Messages.Comp.EquipmentTable.ja
    , equipmentForm = Messages.Comp.EquipmentForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , createNewEquipment = "新しい機器を作成する"
    , newEquipment = "新規機器"
    , reallyDeleteEquipment = "この機器を本当に削除しますか？"
    , deleteThisEquipment = "この機器を削除"
    , correctFormErrors = "フォームの誤りを修正してください。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , equipmentTable = Messages.Comp.EquipmentTable.pt
    , equipmentForm = Messages.Comp.EquipmentForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , createNewEquipment = "Criar novo equipamento"
    , newEquipment = "Novo equipamento"
    , reallyDeleteEquipment = "Realmente excluir este equipamento?"
    , deleteThisEquipment = "Excluir este equipamento"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , equipmentTable = Messages.Comp.EquipmentTable.zh
    , equipmentForm = Messages.Comp.EquipmentForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , createNewEquipment = "建立新設備"
    , newEquipment = "新增設備"
    , reallyDeleteEquipment = "確定要刪除此設備嗎？"
    , deleteThisEquipment = "刪除此設備"
    , correctFormErrors = "請修正表單中的錯誤。"
    }
