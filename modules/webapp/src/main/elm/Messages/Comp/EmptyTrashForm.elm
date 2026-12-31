{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.EmptyTrashForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Messages.Basics
import Messages.Comp.CalEventInput


type alias Texts =
    { basics : Messages.Basics.Texts
    , calEventInput : Messages.Comp.CalEventInput.Texts
    , schedule : String
    , minAge : String
    , minAgeInfo : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , calEventInput = Messages.Comp.CalEventInput.gb tz
    , schedule = "Schedule"
    , minAge = "Minimum Age (Days)"
    , minAgeInfo = "The minimum age in days of an items to be removed. The last-update time is used."
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , calEventInput = Messages.Comp.CalEventInput.de tz
    , schedule = "Zeitplan"
    , minAge = "Mindestalter (Tage)"
    , minAgeInfo = "Das Mindestalter (in Tagen) der Dokumente, die gelöscht werden. Es wird das Datum der letzten Veränderung verwendet."
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , calEventInput = Messages.Comp.CalEventInput.fr tz
    , schedule = "Programmation"
    , minAge = "Durée minimum (jours)"
    , minAgeInfo = "Durée minimum en jours avant qu'un document soit supprimé. L'heure de la dernière mise à jour est utilisée."
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , calEventInput = Messages.Comp.CalEventInput.ja tz
    , schedule = "スケジュール"
    , minAge = "最小期間（日）"
    , minAgeInfo = "削除対象となるアイテムの最小経過日数（日）。最終更新日時が使用されます。"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , calEventInput = Messages.Comp.CalEventInput.pt tz
    , schedule = "Agendamento"
    , minAge = "Idade Mínima (Dias)"
    , minAgeInfo = "A idade mínima em dias de um item a ser removido. A data da última atualização é utilizada."
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , calEventInput = Messages.Comp.CalEventInput.zh tz
    , schedule = "排程"
    , minAge = "最短保留天數"
    , minAgeInfo = "文件被移除前須保留的最少天數，以最後更新時間計算。"
    }
