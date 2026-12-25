{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.TagManage exposing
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
import Messages.Comp.TagForm
import Messages.Comp.TagTable


type alias Texts =
    { basics : Messages.Basics.Texts
    , tagTable : Messages.Comp.TagTable.Texts
    , tagForm : Messages.Comp.TagForm.Texts
    , httpError : Http.Error -> String
    , createNewTag : String
    , newTag : String
    , reallyDeleteTag : String
    , deleteThisTag : String
    , correctFormErrors : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , tagTable = Messages.Comp.TagTable.gb
    , tagForm = Messages.Comp.TagForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , createNewTag = "Create a new tag"
    , newTag = "New Tag"
    , reallyDeleteTag = "Really delete this tag?"
    , deleteThisTag = "Delete this tag"
    , correctFormErrors = "Please correct the errors in the form."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , tagTable = Messages.Comp.TagTable.de
    , tagForm = Messages.Comp.TagForm.de
    , httpError = Messages.Comp.HttpError.de
    , createNewTag = "Neuen Tag erstellen"
    , newTag = "Neuer Tag"
    , reallyDeleteTag = "Den Tag wirklich löschen?"
    , deleteThisTag = "Tag löschen"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , tagTable = Messages.Comp.TagTable.fr
    , tagForm = Messages.Comp.TagForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , createNewTag = "Créer un nouveau tag"
    , newTag = "Nouveau tag"
    , reallyDeleteTag = "Confirmer la suppression du tag ?"
    , deleteThisTag = "Supprimer ce tag"
    , correctFormErrors = "Merci de corriger les erreurs du formulaire"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , tagTable = Messages.Comp.TagTable.ja
    , tagForm = Messages.Comp.TagForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , createNewTag = "新しいタグを作成する"
    , newTag = "新規タグ"
    , reallyDeleteTag = "このタグを本当に削除しますか？"
    , deleteThisTag = "このタグを削除"
    , correctFormErrors = "フォームの入力内容を修正してください。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , tagTable = Messages.Comp.TagTable.pt
    , tagForm = Messages.Comp.TagForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , createNewTag = "Criar uma nova etiqueta"
    , newTag = "Nova etiqueta"
    , reallyDeleteTag = "Deseja realmente excluir esta etiqueta?"
    , deleteThisTag = "Excluir esta etiqueta"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , tagTable = Messages.Comp.TagTable.zh
    , tagForm = Messages.Comp.TagForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , createNewTag = "建立新標籤"
    , newTag = "新增標籤"
    , reallyDeleteTag = "確定要刪除此標籤嗎？"
    , deleteThisTag = "刪除此標籤"
    , correctFormErrors = "請修正表單中的錯誤。"
    }
