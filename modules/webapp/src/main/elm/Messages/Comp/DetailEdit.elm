{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.DetailEdit exposing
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
import Messages.Comp.CustomFieldForm
import Messages.Comp.EquipmentForm
import Messages.Comp.HttpError
import Messages.Comp.OrgForm
import Messages.Comp.PersonForm
import Messages.Comp.TagForm


type alias Texts =
    { basics : Messages.Basics.Texts
    , tagForm : Messages.Comp.TagForm.Texts
    , personForm : Messages.Comp.PersonForm.Texts
    , orgForm : Messages.Comp.OrgForm.Texts
    , equipmentForm : Messages.Comp.EquipmentForm.Texts
    , customFieldForm : Messages.Comp.CustomFieldForm.Texts
    , httpError : Http.Error -> String
    , submitSuccessful : String
    , missingRequiredFields : String
    , addTagHeader : String
    , addPersonHeader : String
    , addOrgHeader : String
    , addEquipmentHeader : String
    , addCustomFieldHeader : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , tagForm = Messages.Comp.TagForm.gb
    , personForm = Messages.Comp.PersonForm.gb
    , orgForm = Messages.Comp.OrgForm.gb
    , equipmentForm = Messages.Comp.EquipmentForm.gb
    , customFieldForm = Messages.Comp.CustomFieldForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , submitSuccessful = "Successfully saved."
    , missingRequiredFields = "Please fill required fields."
    , addTagHeader = "Add Tag"
    , addPersonHeader = "Add Person"
    , addOrgHeader = "Add Organization"
    , addEquipmentHeader = "Add Equipment"
    , addCustomFieldHeader = "Add Custom Field"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , tagForm = Messages.Comp.TagForm.de
    , personForm = Messages.Comp.PersonForm.de
    , orgForm = Messages.Comp.OrgForm.de
    , equipmentForm = Messages.Comp.EquipmentForm.de
    , customFieldForm = Messages.Comp.CustomFieldForm.de
    , httpError = Messages.Comp.HttpError.de
    , submitSuccessful = "Erfolgreich gespeichert."
    , missingRequiredFields = "Bitte die erforderlichen Felder ausfüllen."
    , addTagHeader = "Tag anlegen"
    , addPersonHeader = "Person anlegen"
    , addOrgHeader = "Organisation anlegen"
    , addEquipmentHeader = "Ausstattung anlegen"
    , addCustomFieldHeader = "Benutzerfeld anlegen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , tagForm = Messages.Comp.TagForm.fr
    , personForm = Messages.Comp.PersonForm.fr
    , orgForm = Messages.Comp.OrgForm.fr
    , equipmentForm = Messages.Comp.EquipmentForm.fr
    , customFieldForm = Messages.Comp.CustomFieldForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , submitSuccessful = "Enregistré"
    , missingRequiredFields = "Veuillez compléter les champs requis."
    , addTagHeader = "Ajouter un Tag"
    , addPersonHeader = "Ajouter une personne"
    , addOrgHeader = "Ajouter une organisation"
    , addEquipmentHeader = "Ajouter un équipement"
    , addCustomFieldHeader = "Ajouter un champs personnalisé"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , tagForm = Messages.Comp.TagForm.ja
    , personForm = Messages.Comp.PersonForm.ja
    , orgForm = Messages.Comp.OrgForm.ja
    , equipmentForm = Messages.Comp.EquipmentForm.ja
    , customFieldForm = Messages.Comp.CustomFieldForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , submitSuccessful = "保存に成功しました。"
    , missingRequiredFields = "必須項目を入力してください。"
    , addTagHeader = "タグを追加"
    , addPersonHeader = "人物を追加"
    , addOrgHeader = "組織を追加"
    , addEquipmentHeader = "機器を追加"
    , addCustomFieldHeader = "カスタムフィールドを追加"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , tagForm = Messages.Comp.TagForm.pt
    , personForm = Messages.Comp.PersonForm.pt
    , orgForm = Messages.Comp.OrgForm.pt
    , equipmentForm = Messages.Comp.EquipmentForm.pt
    , customFieldForm = Messages.Comp.CustomFieldForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , submitSuccessful = "Salvo com sucesso."
    , missingRequiredFields = "Por favor, preencha os campos obrigatórios."
    , addTagHeader = "Adicionar etiqueta"
    , addPersonHeader = "Adicionar pessoa"
    , addOrgHeader = "Adicionar organização"
    , addEquipmentHeader = "Adicionar equipamento"
    , addCustomFieldHeader = "Adicionar campo personalizado"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , tagForm = Messages.Comp.TagForm.zh
    , personForm = Messages.Comp.PersonForm.zh
    , orgForm = Messages.Comp.OrgForm.zh
    , equipmentForm = Messages.Comp.EquipmentForm.zh
    , customFieldForm = Messages.Comp.CustomFieldForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , submitSuccessful = "儲存成功。"
    , missingRequiredFields = "請填寫必填欄位。"
    , addTagHeader = "新增標籤"
    , addPersonHeader = "新增人員"
    , addOrgHeader = "新增組織"
    , addEquipmentHeader = "新增設備"
    , addCustomFieldHeader = "新增自訂欄位"
    }
