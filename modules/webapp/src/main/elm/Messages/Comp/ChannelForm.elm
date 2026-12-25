{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ChannelForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics
import Messages.Comp.NotificationGotifyForm
import Messages.Comp.NotificationHttpForm
import Messages.Comp.NotificationMailForm
import Messages.Comp.NotificationMatrixForm


type alias Texts =
    { basics : Messages.Basics.Texts
    , matrixForm : Messages.Comp.NotificationMatrixForm.Texts
    , gotifyForm : Messages.Comp.NotificationGotifyForm.Texts
    , mailForm : Messages.Comp.NotificationMailForm.Texts
    , httpForm : Messages.Comp.NotificationHttpForm.Texts
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , matrixForm = Messages.Comp.NotificationMatrixForm.gb
    , gotifyForm = Messages.Comp.NotificationGotifyForm.gb
    , mailForm = Messages.Comp.NotificationMailForm.gb
    , httpForm = Messages.Comp.NotificationHttpForm.gb
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , matrixForm = Messages.Comp.NotificationMatrixForm.de
    , gotifyForm = Messages.Comp.NotificationGotifyForm.de
    , mailForm = Messages.Comp.NotificationMailForm.de
    , httpForm = Messages.Comp.NotificationHttpForm.de
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , matrixForm = Messages.Comp.NotificationMatrixForm.fr
    , gotifyForm = Messages.Comp.NotificationGotifyForm.fr
    , mailForm = Messages.Comp.NotificationMailForm.fr
    , httpForm = Messages.Comp.NotificationHttpForm.fr
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , matrixForm = Messages.Comp.NotificationMatrixForm.ja
    , gotifyForm = Messages.Comp.NotificationGotifyForm.ja
    , mailForm = Messages.Comp.NotificationMailForm.ja
    , httpForm = Messages.Comp.NotificationHttpForm.ja
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , matrixForm = Messages.Comp.NotificationMatrixForm.pt
    , gotifyForm = Messages.Comp.NotificationGotifyForm.pt
    , mailForm = Messages.Comp.NotificationMailForm.pt
    , httpForm = Messages.Comp.NotificationHttpForm.pt
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , matrixForm = Messages.Comp.NotificationMatrixForm.zh
    , gotifyForm = Messages.Comp.NotificationGotifyForm.zh
    , mailForm = Messages.Comp.NotificationMailForm.zh
    , httpForm = Messages.Comp.NotificationHttpForm.zh
    }
