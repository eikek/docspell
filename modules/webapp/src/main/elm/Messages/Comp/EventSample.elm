{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.EventSample exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.EventType exposing (EventType)
import Http
import Messages.Comp.HttpError
import Messages.Data.EventType


type alias Texts =
    { eventType : EventType -> Messages.Data.EventType.Texts
    , httpError : Http.Error -> String
    , selectEvent : String
    }


gb : Texts
gb =
    { eventType = Messages.Data.EventType.gb
    , httpError = Messages.Comp.HttpError.gb
    , selectEvent = "Select event…"
    }


de : Texts
de =
    { eventType = Messages.Data.EventType.de
    , httpError = Messages.Comp.HttpError.de
    , selectEvent = "Ereignis wählen…"
    }


fr : Texts
fr =
    { eventType = Messages.Data.EventType.fr
    , httpError = Messages.Comp.HttpError.fr
    , selectEvent = "Sélectionner un événement…"
    }


ja : Texts
ja =
    { eventType = Messages.Data.EventType.ja
    , httpError = Messages.Comp.HttpError.ja
    , selectEvent = "イベントを選択…"
    }


pt : Texts
pt =
    { eventType = Messages.Data.EventType.pt
    , httpError = Messages.Comp.HttpError.pt
    , selectEvent = "Selecionar evento…"
    }


zh : Texts
zh =
    { eventType = Messages.Data.EventType.zh
    , httpError = Messages.Comp.HttpError.zh
    , selectEvent = "選擇事件…"
    }
