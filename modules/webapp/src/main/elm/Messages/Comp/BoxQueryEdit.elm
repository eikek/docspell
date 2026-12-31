{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BoxQueryEdit exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Messages.Comp.BoxSearchQueryInput
import Messages.Comp.ItemColumnDropdown


type alias Texts =
    { columnDropdown : Messages.Comp.ItemColumnDropdown.Texts
    , searchQuery : Messages.Comp.BoxSearchQueryInput.Texts
    , showColumnHeaders : String
    }


gb : Texts
gb =
    { columnDropdown = Messages.Comp.ItemColumnDropdown.gb
    , searchQuery = Messages.Comp.BoxSearchQueryInput.gb
    , showColumnHeaders = "Show column headers"
    }


de : Texts
de =
    { columnDropdown = Messages.Comp.ItemColumnDropdown.de
    , searchQuery = Messages.Comp.BoxSearchQueryInput.de
    , showColumnHeaders = "Spaltennamen anzeigen"
    }


fr : Texts
fr =
    { columnDropdown = Messages.Comp.ItemColumnDropdown.fr
    , searchQuery = Messages.Comp.BoxSearchQueryInput.fr
    , showColumnHeaders = "Voir les entêtes des colonnes"
    }


ja : Texts
ja =
    { columnDropdown = Messages.Comp.ItemColumnDropdown.ja
    , searchQuery = Messages.Comp.BoxSearchQueryInput.ja
    , showColumnHeaders = "列ヘッダーを表示"
    }


pt : Texts
pt =
    { columnDropdown = Messages.Comp.ItemColumnDropdown.pt
    , searchQuery = Messages.Comp.BoxSearchQueryInput.pt
    , showColumnHeaders = "Mostrar cabeçalhos das colunas"
    }


zh : Texts
zh =
    { columnDropdown = Messages.Comp.ItemColumnDropdown.zh
    , searchQuery = Messages.Comp.BoxSearchQueryInput.zh
    , showColumnHeaders = "顯示欄位標題"
    }
