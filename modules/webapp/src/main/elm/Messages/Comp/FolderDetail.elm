{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.FolderDetail exposing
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


type alias Texts =
    { basics : Messages.Basics.Texts
    , httpError : Http.Error -> String
    , reallyDeleteThisFolder : String
    , autoOwnerInfo : String
    , modifyInfo : String
    , notOwnerInfo : String
    , members : String
    , addMember : String
    , add : String
    , removeMember : String
    , deleteThisFolder : String
    , folderCreated : String
    , nameChangeSuccessful : String
    , deleteSuccessful : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , reallyDeleteThisFolder = "Really delete this folder?"
    , autoOwnerInfo = "You are automatically set as owner of this new folder."
    , modifyInfo = "Modify this folder by changing the name or add/remove members."
    , notOwnerInfo = "You are not the owner of this folder and therefore are not allowed to edit it."
    , members = "Members"
    , addMember = "Add a new member"
    , add = "Add"
    , removeMember = "Remove this member"
    , deleteThisFolder = "Delete this folder"
    , folderCreated = "Folder has been created."
    , nameChangeSuccessful = "Name has been changed."
    , deleteSuccessful = "Folder has been deleted."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , reallyDeleteThisFolder = "Den Ordner wirklich löschen?"
    , autoOwnerInfo = "Du wirst automatisch als Besizter des neuen Ordners gesetzt."
    , modifyInfo = "Der Ordnername sowie die Mitglieder können geändert werden."
    , notOwnerInfo = "Du bist nicht der Besitzer des Ordners und kannst ihn daher auch nicht ändern."
    , members = "Mitglieder"
    , addMember = "Neues Mitglied hinzufügen"
    , add = "Hinzufügen"
    , removeMember = "Mitglied entfernen"
    , deleteThisFolder = "Den Ordner löschen"
    , folderCreated = "Der Ordner wurde erstellt."
    , nameChangeSuccessful = "Der Name wurde aktualisiert."
    , deleteSuccessful = "Der Ordner wurde gelöscht."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , reallyDeleteThisFolder = "Confirmer la suppression de ce dossier ?"
    , autoOwnerInfo = "Le créateur d'un nouveau dossier en est automatiquement propriétaire."
    , modifyInfo = "Modifier le nom ou les membres de ce dossier."
    , notOwnerInfo = "Vous n'êtes pas propriétaire de ce dossier donc pas autorisé à le modifier."
    , members = "Membres"
    , addMember = "Ajouter un nouveau membre"
    , add = "Ajouter"
    , removeMember = "Supprimer ce membre"
    , deleteThisFolder = "Supprimer ce dossier"
    , folderCreated = "Dossier créé"
    , nameChangeSuccessful = "Nom modifié"
    , deleteSuccessful = "Dossier supprimé"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , reallyDeleteThisFolder = "このフォルダを本当に削除しますか？"
    , autoOwnerInfo = "新しいフォルダの所有者は自動的にあなたに設定されました。"
    , modifyInfo = "名前の変更やメンバーの追加・削除で、このフォルダを編集できます。"
    , notOwnerInfo = "あなたは acest フォルダの所有者ではないため、編集できません。"
    , members = "メンバー"
    , addMember = "新しいメンバーを追加"
    , add = "追加"
    , removeMember = "このメンバーを削除"
    , deleteThisFolder = "このフォルダを削除"
    , folderCreated = "フォルダを作成しました。"
    , nameChangeSuccessful = "名前を変更しました。"
    , deleteSuccessful = "フォルダを削除しました。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , reallyDeleteThisFolder = "Deseja realmente excluir esta pasta?"
    , autoOwnerInfo = "Você foi definido automaticamente como proprietário desta nova pasta."
    , modifyInfo = "Modifique esta pasta alterando o nome ou adicionando/removendo membros."
    , notOwnerInfo = "Você não é o proprietário desta pasta e, portanto, não tem permissão para editá-la."
    , members = "Membros"
    , addMember = "Adicionar novo membro"
    , add = "Adicionar"
    , removeMember = "Remover este membro"
    , deleteThisFolder = "Excluir esta pasta"
    , folderCreated = "A pasta foi criada."
    , nameChangeSuccessful = "O nome foi alterado."
    , deleteSuccessful = "A pasta foi excluída."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , reallyDeleteThisFolder = "確定要刪除此資料夾嗎？"
    , autoOwnerInfo = "您已自動被設為此新資料夾的擁有者。"
    , modifyInfo = "透過變更名稱或新增／移除成員來修改此資料夾。"
    , notOwnerInfo = "您不是此資料夾的擁有者，因此無權編輯。"
    , members = "成員"
    , addMember = "新增成員"
    , add = "新增"
    , removeMember = "移除此成員"
    , deleteThisFolder = "刪除此資料夾"
    , folderCreated = "資料夾已建立。"
    , nameChangeSuccessful = "名稱已變更。"
    , deleteSuccessful = "資料夾已刪除。"
    }
