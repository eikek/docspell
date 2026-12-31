{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.PersonTable exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.PersonUse exposing (PersonUse)
import Messages.Basics
import Messages.Data.PersonUse


type alias Texts =
    { basics : Messages.Basics.Texts
    , address : String
    , contact : String
    , use : String
    , personUseLabel : PersonUse -> String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , address = "Address"
    , contact = "Contact"
    , use = "Use"
    , personUseLabel = Messages.Data.PersonUse.gb
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , address = "Addresse"
    , contact = "Kontakt"
    , use = "Art"
    , personUseLabel = Messages.Data.PersonUse.de
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , address = "Adresse"
    , contact = "Contact"
    , use = "Utiliser"
    , personUseLabel = Messages.Data.PersonUse.fr
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , address = "住所"
    , contact = "連絡先"
    , use = "使用方法"
    , personUseLabel = Messages.Data.PersonUse.ja
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , address = "Endereço"
    , contact = "Contato"
    , use = "Uso"
    , personUseLabel = Messages.Data.PersonUse.pt
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , address = "地址"
    , contact = "聯絡方式"
    , use = "用途"
    , personUseLabel = Messages.Data.PersonUse.zh
    }
