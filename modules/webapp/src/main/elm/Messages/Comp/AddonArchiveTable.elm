{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.AddonArchiveTable exposing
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
    , version : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , version = "Version"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , version = "Version"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , version = "Version"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , version = "バージョン"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , version = "Versão"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , version = "版本"
    }
