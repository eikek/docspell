{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemColumnDropdown exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics
import Messages.Data.ItemColumn


type alias Texts =
    { basics : Messages.Basics.Texts
    , column : Messages.Data.ItemColumn.Texts
    , placeholder : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , column = Messages.Data.ItemColumn.gb
    , placeholder = "Choose…"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , column = Messages.Data.ItemColumn.de
    , placeholder = "Wähle…"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , column = Messages.Data.ItemColumn.fr
    , placeholder = "Choisir …"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , column = Messages.Data.ItemColumn.ja
    , placeholder = "選択…"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , column = Messages.Data.ItemColumn.pt
    , placeholder = "Selecionar…"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , column = Messages.Data.ItemColumn.zh
    , placeholder = "選擇…"
    }
