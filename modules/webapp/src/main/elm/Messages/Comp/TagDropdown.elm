{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.TagDropdown exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics


type alias Texts =
    { basics : Messages.Basics.Texts
    , placeholder : String
    , noCategory : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , placeholder = "Search…"
    , noCategory = "No category"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , placeholder = "Suche…"
    , noCategory = "Keine Kategorie"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , placeholder = "Rechercher…"
    , noCategory = "Aucune catégorie"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , placeholder = "検索…"
    , noCategory = "カテゴリなし"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , placeholder = "Buscar…"
    , noCategory = "Sem categoria"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , placeholder = "搜尋…"
    , noCategory = "無類別"
    }
