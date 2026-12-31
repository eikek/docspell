{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ChannelRefInput exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics
import Messages.Data.ChannelType


type alias Texts =
    { basics : Messages.Basics.Texts
    , channelType : Messages.Data.ChannelType.Texts
    , placeholder : String
    , noCategory : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , channelType = Messages.Data.ChannelType.gb
    , placeholder = "Choose…"
    , noCategory = "No channel"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , channelType = Messages.Data.ChannelType.de
    , placeholder = "Wähle…"
    , noCategory = "Kein Kanal"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , channelType = Messages.Data.ChannelType.fr
    , placeholder = "Choisir..."
    , noCategory = "Pas de canal"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , channelType = Messages.Data.ChannelType.ja
    , placeholder = "選択..."
    , noCategory = "チャンネルなし"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , channelType = Messages.Data.ChannelType.pt
    , placeholder = "Escolher…"
    , noCategory = "Nenhum canal"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , channelType = Messages.Data.ChannelType.zh
    , placeholder = "選擇…"
    , noCategory = "無管道"
    }
