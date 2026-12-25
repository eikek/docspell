{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.NotificationMatrixForm exposing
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
    , homeServer : String
    , roomId : String
    , accessKey : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , homeServer = "Homeserver URL"
    , roomId = "Room ID"
    , accessKey = "Access Token"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , homeServer = "Homeserver URL"
    , roomId = "Room ID"
    , accessKey = "Access Token"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , homeServer = "URL du homeserver"
    , roomId = "Room ID"
    , accessKey = "Token d'accès"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , homeServer = "Homeserver URL"
    , roomId = "ルームID"
    , accessKey = "アクセストークン"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , homeServer = "URL do homeserver"
    , roomId = "ID da sala"
    , accessKey = "Token de acesso"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , homeServer = "Homeserver URL"
    , roomId = "聊天室 ID"
    , accessKey = "存取權杖"
    }
