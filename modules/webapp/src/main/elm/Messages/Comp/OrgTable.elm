{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.OrgTable exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.OrgUse exposing (OrgUse)
import Messages.Basics
import Messages.Data.OrgUse


type alias Texts =
    { basics : Messages.Basics.Texts
    , address : String
    , contact : String
    , use : String
    , orgUseLabel : OrgUse -> String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , address = "Address"
    , contact = "Contact"
    , use = "Use"
    , orgUseLabel = Messages.Data.OrgUse.gb
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , address = "Addresse"
    , contact = "Kontakt"
    , use = "Typ"
    , orgUseLabel = Messages.Data.OrgUse.de
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , address = "Adresse"
    , contact = "Contact"
    , use = "Utiliser"
    , orgUseLabel = Messages.Data.OrgUse.fr
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , address = "住所"
    , contact = "連絡先"
    , use = "使用状況"
    , orgUseLabel = Messages.Data.OrgUse.ja
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , address = "Endereço"
    , contact = "Contato"
    , use = "Uso"
    , orgUseLabel = Messages.Data.OrgUse.pt
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , address = "地址"
    , contact = "聯絡方式"
    , use = "用途"
    , orgUseLabel = Messages.Data.OrgUse.zh
    }
