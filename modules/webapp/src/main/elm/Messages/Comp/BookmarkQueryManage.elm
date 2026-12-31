{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BookmarkQueryManage exposing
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
import Messages.Comp.BookmarkQueryForm
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , form : Messages.Comp.BookmarkQueryForm.Texts
    , httpError : Http.Error -> String
    , formInvalid : String
    , saved : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , form = Messages.Comp.BookmarkQueryForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , formInvalid = "Please correct errors in the form"
    , saved = "Bookmark saved"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , form = Messages.Comp.BookmarkQueryForm.de
    , httpError = Messages.Comp.HttpError.de
    , formInvalid = "Bitte korrigiere das Formular"
    , saved = "Bookmark gespeichert"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , form = Messages.Comp.BookmarkQueryForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , formInvalid = "Veuillez corriger les erreurs du formulaire"
    , saved = "Favori enregistré"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , form = Messages.Comp.BookmarkQueryForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , formInvalid = "フォームの入力内容を修正してください"
    , saved = "ブックマークを保存しました"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , form = Messages.Comp.BookmarkQueryForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , formInvalid = "Por favor, corrija os erros no formulário"
    , saved = "Marcador salvo"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , form = Messages.Comp.BookmarkQueryForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , formInvalid = "請修正表單中的錯誤"
    , saved = "書籤已儲存"
    }
