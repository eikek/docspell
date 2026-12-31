{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.DueItemsTaskList exposing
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
    , summary : String
    , schedule : String
    , connection : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , channelType = Messages.Data.ChannelType.gb
    , summary = "Summary"
    , schedule = "Schedule"
    , connection = "Channel"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , channelType = Messages.Data.ChannelType.de
    , summary = "Kurzbeschreibung"
    , schedule = "Zeitplan"
    , connection = "Kanal"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , channelType = Messages.Data.ChannelType.fr
    , summary = "Résumé"
    , schedule = "Programmation"
    , connection = "Canal"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , channelType = Messages.Data.ChannelType.ja
    , summary = "概要"
    , schedule = "スケジュール"
    , connection = "接続"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , channelType = Messages.Data.ChannelType.pt
    , summary = "Resumo"
    , schedule = "Agendamento"
    , connection = "Canal"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , channelType = Messages.Data.ChannelType.zh
    , summary = "摘要"
    , schedule = "排程"
    , connection = "管道"
    }
