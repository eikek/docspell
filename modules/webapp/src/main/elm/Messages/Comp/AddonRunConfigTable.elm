{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.AddonRunConfigTable exposing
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
    , enabled : String
    , trigger : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , enabled = "Enabled"
    , trigger = "Triggered"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , enabled = "Aktive"
    , trigger = "Auslöser"
    }



-- TODO translate-fr


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , enabled = "Enabled"
    , trigger = "Triggered"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , enabled = "有効"
    , trigger = "トリガー済み"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , enabled = "Ativado"
    , trigger = "Acionado"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , enabled = "已啟用"
    , trigger = "觸發方式"
    }
