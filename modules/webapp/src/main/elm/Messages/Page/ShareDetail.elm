{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Page.ShareDetail exposing (..)

import Data.Fields exposing (Field)
import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Basics
import Messages.Comp.HttpError
import Messages.Comp.SharePasswordForm
import Messages.Data.Fields
import Messages.DateFormat
import Messages.UiLanguage exposing (UiLanguage(..))


type alias Texts =
    { passwordForm : Messages.Comp.SharePasswordForm.Texts
    , basics : Messages.Basics.Texts
    , field : Field -> String
    , formatDateLong : Int -> String
    , formatDateShort : Int -> String
    , httpError : Http.Error -> String
    , authFailed : String
    , tagsAndFields : String
    , noName : String
    , unconfirmed : String
    }


gb : TimeZone -> Texts
gb tz =
    { passwordForm = Messages.Comp.SharePasswordForm.gb
    , basics = Messages.Basics.gb
    , field = Messages.Data.Fields.gb
    , formatDateLong = Messages.DateFormat.formatDateLong English tz
    , formatDateShort = Messages.DateFormat.formatDateShort English tz
    , authFailed = "This share does not exist."
    , httpError = Messages.Comp.HttpError.gb
    , tagsAndFields = "Tags & Fields"
    , noName = "No name"
    , unconfirmed = "Unconfirmed"
    }


de : TimeZone -> Texts
de tz =
    { passwordForm = Messages.Comp.SharePasswordForm.de
    , basics = Messages.Basics.de
    , field = Messages.Data.Fields.de
    , formatDateLong = Messages.DateFormat.formatDateLong German tz
    , formatDateShort = Messages.DateFormat.formatDateShort German tz
    , authFailed = "Diese Freigabe existiert nicht."
    , httpError = Messages.Comp.HttpError.de
    , tagsAndFields = "Tags & Felder"
    , noName = "Kein Name"
    , unconfirmed = "Nicht bestätigt"
    }


fr : TimeZone -> Texts
fr tz =
    { passwordForm = Messages.Comp.SharePasswordForm.fr
    , basics = Messages.Basics.fr
    , field = Messages.Data.Fields.fr
    , formatDateLong = Messages.DateFormat.formatDateLong French tz
    , formatDateShort = Messages.DateFormat.formatDateShort French tz
    , authFailed = "Ce partage n'existe pas."
    , httpError = Messages.Comp.HttpError.fr
    , tagsAndFields = "Tags & champs"
    , noName = "Aucun nom"
    , unconfirmed = "Non validé"
    }


ja : TimeZone -> Texts
ja tz =
    { passwordForm = Messages.Comp.SharePasswordForm.ja
    , basics = Messages.Basics.ja
    , field = Messages.Data.Fields.ja
    , formatDateLong = Messages.DateFormat.formatDateLong Japanese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Japanese tz
    , authFailed = "この共有リンクは存在しません。"
    , httpError = Messages.Comp.HttpError.ja
    , tagsAndFields = "タグとフィールド"
    , noName = "名前なし"
    , unconfirmed = "未確認"
    }


pt : TimeZone -> Texts
pt tz =
    { passwordForm = Messages.Comp.SharePasswordForm.pt
    , basics = Messages.Basics.pt
    , field = Messages.Data.Fields.pt
    , formatDateLong = Messages.DateFormat.formatDateLong Portuguese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Portuguese tz
    , authFailed = "Este compartilhamento não existe."
    , httpError = Messages.Comp.HttpError.pt
    , tagsAndFields = "Etiquetas e Campos"
    , noName = "Sem nome"
    , unconfirmed = "Não confirmado"
    }


zh : TimeZone -> Texts
zh tz =
    { passwordForm = Messages.Comp.SharePasswordForm.zh
    , basics = Messages.Basics.zh
    , field = Messages.Data.Fields.zh
    , formatDateLong = Messages.DateFormat.formatDateLong Chinese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Chinese tz
    , authFailed = "此分享不存在。"
    , httpError = Messages.Comp.HttpError.zh
    , tagsAndFields = "標籤與欄位"
    , noName = "無名稱"
    , unconfirmed = "未確認"
    }
