{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.NotificationHttpForm exposing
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
    , httpUrl : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , httpUrl = "Http URL"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , httpUrl = "URL"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , httpUrl = "URL HTTP"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , httpUrl = "HTTP URL"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , httpUrl = "URL HTTP"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , httpUrl = "HTTP URL"
    }
