{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.OrgUse exposing
    ( de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.OrgUse exposing (OrgUse(..))


gb : OrgUse -> String
gb pu =
    case pu of
        Correspondent ->
            "Correspondent"

        Disabled ->
            "Disabled"


de : OrgUse -> String
de pu =
    case pu of
        Correspondent ->
            "Korrespondent"

        Disabled ->
            "Deaktiviert"


fr : OrgUse -> String
fr pu =
    case pu of
        Correspondent ->
            "Correspondant"

        Disabled ->
            "inactif"


ja : OrgUse -> String
ja pu =
    case pu of
        Correspondent ->
            "対応者"

        Disabled ->
            "無効"


pt : OrgUse -> String
pt pu =
    case pu of
        Correspondent ->
            "Correspondente"

        Disabled ->
            "Desativada"


zh : OrgUse -> String
zh pu =
    case pu of
        Correspondent ->
            "往來對象"

        Disabled ->
            "已停用"
