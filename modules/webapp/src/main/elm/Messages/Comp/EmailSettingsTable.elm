{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.EmailSettingsTable exposing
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
    , hostPort : String
    , from : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , hostPort = "Host/Port"
    , from = "From"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , hostPort = "Server/Port"
    , from = "Absender"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , hostPort = "Hôte/Port"
    , from = "De"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , hostPort = "ホスト/ポート"
    , from = "送信元"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , hostPort = "Host/Porta"
    , from = "De"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , hostPort = "主機／連接埠"
    , from = "寄件者"
    }
