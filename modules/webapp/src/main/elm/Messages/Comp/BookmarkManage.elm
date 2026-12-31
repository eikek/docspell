{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BookmarkManage exposing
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
import Messages.Comp.BookmarkTable
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , bookmarkTable : Messages.Comp.BookmarkTable.Texts
    , bookmarkForm : Messages.Comp.BookmarkQueryForm.Texts
    , httpError : Http.Error -> String
    , newBookmark : String
    , reallyDeleteBookmark : String
    , createNewBookmark : String
    , deleteThisBookmark : String
    , correctFormErrors : String
    , userBookmarks : String
    , collectiveBookmarks : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , bookmarkTable = Messages.Comp.BookmarkTable.gb
    , bookmarkForm = Messages.Comp.BookmarkQueryForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , newBookmark = "New bookmark"
    , reallyDeleteBookmark = "Really delete this bookmark?"
    , createNewBookmark = "Create new bookmark"
    , deleteThisBookmark = "Delete this bookmark"
    , correctFormErrors = "Please correct the errors in the form."
    , userBookmarks = "Personal bookmarks"
    , collectiveBookmarks = "Collective bookmarks"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , bookmarkTable = Messages.Comp.BookmarkTable.de
    , bookmarkForm = Messages.Comp.BookmarkQueryForm.de
    , httpError = Messages.Comp.HttpError.de
    , newBookmark = "Neue Freigabe"
    , reallyDeleteBookmark = "Diese Freigabe wirklich entfernen?"
    , createNewBookmark = "Neue Freigabe erstellen"
    , deleteThisBookmark = "Freigabe löschen"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    , userBookmarks = "Persönliche Bookmarks"
    , collectiveBookmarks = "Kollektivbookmarks"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , bookmarkTable = Messages.Comp.BookmarkTable.fr
    , bookmarkForm = Messages.Comp.BookmarkQueryForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , newBookmark = "Nouveau favori"
    , reallyDeleteBookmark = "Confirmer la suppression de ce  favori ?"
    , createNewBookmark = "Créer un nouveau favori"
    , deleteThisBookmark = "Supprimer ce favori"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire"
    , userBookmarks = "Favoris personnels"
    , collectiveBookmarks = "Favoris de groupe"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , bookmarkTable = Messages.Comp.BookmarkTable.ja
    , bookmarkForm = Messages.Comp.BookmarkQueryForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , newBookmark = "新しいブックマーク"
    , reallyDeleteBookmark = "このブックマークを本当に削除しますか？"
    , createNewBookmark = "新しいブックマークを作成"
    , deleteThisBookmark = "このブックマークを削除"
    , correctFormErrors = "フォームの入力内容を修正してください。"
    , userBookmarks = "個人のブックマーク"
    , collectiveBookmarks = "共有のブックマーク"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , bookmarkTable = Messages.Comp.BookmarkTable.pt
    , bookmarkForm = Messages.Comp.BookmarkQueryForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , newBookmark = "Novo favorito"
    , reallyDeleteBookmark = "Deseja realmente excluir este favorito?"
    , createNewBookmark = "Criar novo favorito"
    , deleteThisBookmark = "Excluir este favorito"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    , userBookmarks = "Favoritos pessoais"
    , collectiveBookmarks = "Favoritos do coletivo"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , bookmarkTable = Messages.Comp.BookmarkTable.zh
    , bookmarkForm = Messages.Comp.BookmarkQueryForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , newBookmark = "新增書籤"
    , reallyDeleteBookmark = "確定要刪除此書籤嗎？"
    , createNewBookmark = "建立新書籤"
    , deleteThisBookmark = "刪除此書籤"
    , correctFormErrors = "請修正表單中的錯誤。"
    , userBookmarks = "個人書籤"
    , collectiveBookmarks = "群組書籤"
    }
