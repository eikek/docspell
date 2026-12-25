{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ChangePasswordForm exposing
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
    , currentPassword : String
    , newPassword : String
    , repeatPassword : String
    , currentPasswordPlaceholder : String
    , newPasswordPlaceholder : String
    , repeatPasswordPlaceholder : String
    , passwordMismatch : String
    , fillRequiredFields : String
    , passwordChangeSuccessful : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , currentPassword = "Current Password"
    , newPassword = "New Password"
    , repeatPassword = "New Password (repeat)"
    , currentPasswordPlaceholder = "Password"
    , newPasswordPlaceholder = "Password"
    , repeatPasswordPlaceholder = "Password"
    , passwordMismatch = "The passwords do not match."
    , fillRequiredFields = "Please fill required fields."
    , passwordChangeSuccessful = "Password has been changed."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , currentPassword = "Passwort ändern"
    , newPassword = "Neues Passwort"
    , repeatPassword = "Neues Passwort (Wiederholung)"
    , currentPasswordPlaceholder = "Passwort"
    , newPasswordPlaceholder = "Passwort"
    , repeatPasswordPlaceholder = "Passwort"
    , passwordMismatch = "Die Passwörter stimmen nicht überein."
    , fillRequiredFields = "Bitte die erforderlichen Felder ausfüllen."
    , passwordChangeSuccessful = "Das Passwort wurde geändert."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , currentPassword = "Mot de passe actuel"
    , newPassword = "Nouveau mot de passe"
    , repeatPassword = "Nouveau mot de passe (confirmation)"
    , currentPasswordPlaceholder = "Mot de passe"
    , newPasswordPlaceholder = "Mot de passe"
    , repeatPasswordPlaceholder = "Mot de passe"
    , passwordMismatch = "Les mots de passe ne correspondent pas."
    , fillRequiredFields = "Veuillez compléter les champs requis."
    , passwordChangeSuccessful = "Le mot de passe a été mis à jour."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , currentPassword = "現在のパスワード"
    , newPassword = "新しいパスワード"
    , repeatPassword = "新しいパスワード（再入力）"
    , currentPasswordPlaceholder = "パスワード"
    , newPasswordPlaceholder = "パスワード"
    , repeatPasswordPlaceholder = "パスワード"
    , passwordMismatch = "パスワードが一致しません。"
    , fillRequiredFields = "必須項目を入力してください。"
    , passwordChangeSuccessful = "パスワードを変更しました。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , currentPassword = "Senha atual"
    , newPassword = "Nova senha"
    , repeatPassword = "Nova senha (repetir)"
    , currentPasswordPlaceholder = "Senha"
    , newPasswordPlaceholder = "Senha"
    , repeatPasswordPlaceholder = "Senha"
    , passwordMismatch = "As senhas não coincidem."
    , fillRequiredFields = "Por favor, preencha os campos obrigatórios."
    , passwordChangeSuccessful = "A senha foi alterada."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , currentPassword = "目前密碼"
    , newPassword = "新密碼"
    , repeatPassword = "新密碼（再次輸入）"
    , currentPasswordPlaceholder = "密碼"
    , newPasswordPlaceholder = "密碼"
    , repeatPasswordPlaceholder = "密碼"
    , passwordMismatch = "密碼不一致。"
    , fillRequiredFields = "請填寫必填欄位。"
    , passwordChangeSuccessful = "密碼已變更。"
    }
