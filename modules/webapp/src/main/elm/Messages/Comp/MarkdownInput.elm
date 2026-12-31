{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.MarkdownInput exposing
    ( Texts
    , de
    , fr
    , gb
    , ja
    , pt
    , zh
    )


type alias Texts =
    { placeholder : String
    }


gb : Texts
gb =
    { placeholder = "Add notes here…"
    }


de : Texts
de =
    { placeholder = "Hier Notizen hinzufügen…"
    }


fr : Texts
fr =
    { placeholder = "Ajouter des notes ici…"
    }


ja : Texts
ja =
    { placeholder = "ここにメモを追加…"
    }


pt : Texts
pt =
    { placeholder = "Adicionar notas aqui..."
    }


zh : Texts
zh =
    { placeholder = "在此新增備註…"
    }
