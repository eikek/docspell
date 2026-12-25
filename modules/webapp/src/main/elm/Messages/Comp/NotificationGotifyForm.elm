{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.NotificationGotifyForm exposing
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
    , gotifyUrl : String
    , appKey : String
    , priority : String
    , priorityInfo : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , gotifyUrl = "Gotify URL"
    , appKey = "App Key"
    , priority = "Priority"
    , priorityInfo = "A number denoting the importance of a message controlling notification behaviour. The higher the more important."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , gotifyUrl = "Gotify URL"
    , appKey = "App Key"
    , priority = "Priorität"
    , priorityInfo = "Eine Zahl, um die Wichtigkeit anzugeben (je höher desto wichtiger). Es steuert, wie eine Notifizierung erscheint."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , gotifyUrl = "Gotify URL"
    , appKey = "App Key"
    , priority = "Priorité"
    , priorityInfo = "A number denoting the importance of a message controlling notification behaviour. The higher the more important."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , gotifyUrl = "Gotify URL"
    , appKey = "App Key"
    , priority = "優先度"
    , priorityInfo = "通知の挙動を制御するメッセージの重要度を示す数値です。数値が高いほど重要度が高くなります。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , gotifyUrl = "URL do Gotify"
    , appKey = "Chave do App"
    , priority = "Prioridade"
    , priorityInfo = "Um número que indica a importância de uma mensagem e controla o comportamento das notificações. Quanto maior, mais importante."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , gotifyUrl = "Gotify URL"
    , appKey = "應用程式金鑰"
    , priority = "優先順序"
    , priorityInfo = "表示訊息重要程度的數字，用於控制通知行為。數字越大越重要。"
    }
