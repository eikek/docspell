{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BookmarkTable exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    )

import Messages.Basics


type alias Texts =
    { basics : Messages.Basics.Texts
    , user : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , user = "User"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , user = "Benutzer"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , user = "Utilisateur"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , user = "ユーザー"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , user = "Usuário"
    }
