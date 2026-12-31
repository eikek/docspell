{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.UserManage exposing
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
import Messages.Comp.HttpError
import Messages.Comp.UserForm
import Messages.Comp.UserTable


type alias Texts =
    { userTable : Messages.Comp.UserTable.Texts
    , userForm : Messages.Comp.UserForm.Texts
    , httpError : Http.Error -> String
    , users : String
    , newUser : String
    , addNewUser : String
    , reallyDeleteUser : String
    , createNewUser : String
    , basics : Messages.Basics.Texts
    , deleteThisUser : String
    , pleaseCorrectErrors : String
    , notDeleteCurrentUser : String
    , folders : String
    , sentMails : String
    , shares : String
    , deleteFollowingData : String
    }


gb : TimeZone -> Texts
gb tz =
    { userTable = Messages.Comp.UserTable.gb tz
    , userForm = Messages.Comp.UserForm.gb
    , basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , users = "Users"
    , newUser = "New user"
    , addNewUser = "Add new user"
    , reallyDeleteUser = "Really delete this user?"
    , createNewUser = "Create new user"
    , deleteThisUser = "Delete this user"
    , pleaseCorrectErrors = "Please correct the errors in the form."
    , notDeleteCurrentUser = "You can't delete the user you are currently logged in with."
    , folders = "Folders"
    , sentMails = "sent mails"
    , shares = "shares"
    , deleteFollowingData = "The following data will be deleted"
    }


de : TimeZone -> Texts
de tz =
    { userTable = Messages.Comp.UserTable.de tz
    , userForm = Messages.Comp.UserForm.de
    , basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , users = "Benutzer"
    , newUser = "Neuer Benutzer"
    , addNewUser = "Neuen Benutzen hinzufügen"
    , reallyDeleteUser = "Den Benutzer wirklich löschen?"
    , createNewUser = "Neuen Benutzer erstellen"
    , deleteThisUser = "Benutzer löschen"
    , pleaseCorrectErrors = "Bitte korrigiere die Fehler im Formular."
    , notDeleteCurrentUser = "Der aktuelle Benutzer kann nicht gelöscht werden."
    , folders = "Ordner"
    , sentMails = "gesendete E-Mails"
    , shares = "Freigaben"
    , deleteFollowingData = "Die folgenden Daten werden auch gelöscht"
    }


fr : TimeZone -> Texts
fr tz =
    { userTable = Messages.Comp.UserTable.fr tz
    , userForm = Messages.Comp.UserForm.fr
    , basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , users = "Utilisateurs"
    , newUser = "Nouvel utilisateur"
    , addNewUser = "Ajouter un utilisateur"
    , reallyDeleteUser = "Confirmer la suppression de l'utilisateur ?"
    , createNewUser = "Créer un  utilisateur"
    , deleteThisUser = "Supprimer cet  utilisateur"
    , pleaseCorrectErrors = "Merci de corriger les erreurs du formulaire."
    , notDeleteCurrentUser = "Un utilisateur actuellement connecté ne peut être supprimé."
    , folders = "Répertoires"
    , sentMails = "mails envoyés"
    , shares = "partages"
    , deleteFollowingData = "Les éléments suivants seront supprimés"
    }


ja : TimeZone -> Texts
ja tz =
    { userTable = Messages.Comp.UserTable.ja tz
    , userForm = Messages.Comp.UserForm.ja
    , basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , users = "ユーザー"
    , newUser = "新しいユーザー"
    , addNewUser = "新しいユーザーの追加"
    , reallyDeleteUser = "このユーザーを本当に削除しますか？"
    , createNewUser = "新しいユーザーを作成"
    , deleteThisUser = "このユーザーを削除"
    , pleaseCorrectErrors = "フォームの誤りを修正してください。"
    , notDeleteCurrentUser = "現在ログインしているユーザーは削除できません。"
    , folders = "フォルダ"
    , sentMails = "送信済みメール"
    , shares = "共有"
    , deleteFollowingData = "以下のデータが削除されます"
    }


pt : TimeZone -> Texts
pt tz =
    { userTable = Messages.Comp.UserTable.pt tz
    , userForm = Messages.Comp.UserForm.pt
    , basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , users = "Usuários"
    , newUser = "Novo usuário"
    , addNewUser = "Adicionar novo usuário"
    , reallyDeleteUser = "Deseja realmente excluir este usuário?"
    , createNewUser = "Criar novo usuário"
    , deleteThisUser = "Excluir este usuário"
    , pleaseCorrectErrors = "Por favor, corrija os erros no formulário."
    , notDeleteCurrentUser = "Você não pode excluir o usuário atualmente conectado."
    , folders = "Pastas"
    , sentMails = "e-mails enviados"
    , shares = "compartilhamentos"
    , deleteFollowingData = "Os seguintes dados serão excluídos"
    }


zh : TimeZone -> Texts
zh tz =
    { userTable = Messages.Comp.UserTable.zh tz
    , userForm = Messages.Comp.UserForm.zh
    , basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , users = "使用者"
    , newUser = "新增使用者"
    , addNewUser = "新增使用者"
    , reallyDeleteUser = "確定要刪除此使用者嗎？"
    , createNewUser = "建立新使用者"
    , deleteThisUser = "刪除此使用者"
    , pleaseCorrectErrors = "請修正表單中的錯誤。"
    , notDeleteCurrentUser = "您無法刪除目前登入的使用者。"
    , folders = "資料夾"
    , sentMails = "已寄出的郵件"
    , shares = "分享"
    , deleteFollowingData = "以下資料將被刪除"
    }
