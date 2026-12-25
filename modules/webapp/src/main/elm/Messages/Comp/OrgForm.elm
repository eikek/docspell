{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.OrgForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.ContactType exposing (ContactType)
import Data.OrgUse exposing (OrgUse)
import Messages.Basics
import Messages.Comp.AddressForm
import Messages.Data.ContactType
import Messages.Data.OrgUse


type alias Texts =
    { basics : Messages.Basics.Texts
    , addressForm : Messages.Comp.AddressForm.Texts
    , orgUseLabel : OrgUse -> String
    , shortName : String
    , use : String
    , useAsCorrespondent : String
    , dontUseForSuggestions : String
    , address : String
    , contacts : String
    , contactTypeLabel : ContactType -> String
    , notes : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , addressForm = Messages.Comp.AddressForm.gb
    , orgUseLabel = Messages.Data.OrgUse.gb
    , shortName = "Short Name"
    , use = "Use"
    , useAsCorrespondent = "Use as correspondent"
    , dontUseForSuggestions = "Do not use for suggestions."
    , address = "Address"
    , contacts = "Contacts"
    , contactTypeLabel = Messages.Data.ContactType.gb
    , notes = "Notes"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , addressForm = Messages.Comp.AddressForm.de
    , orgUseLabel = Messages.Data.OrgUse.de
    , shortName = "Kurzname"
    , use = "Art"
    , useAsCorrespondent = "Als Korrespondent verwenden"
    , dontUseForSuggestions = "Nicht für Vorschläge verwenden."
    , address = "Addresse"
    , contacts = "Kontakte"
    , contactTypeLabel = Messages.Data.ContactType.de
    , notes = "Notizen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , addressForm = Messages.Comp.AddressForm.fr
    , orgUseLabel = Messages.Data.OrgUse.fr
    , shortName = "Nom court"
    , use = "Rôle"
    , useAsCorrespondent = "Correspondant"
    , dontUseForSuggestions = "Ignorer des suggestions."
    , address = "Addresse"
    , contacts = "Contacts"
    , contactTypeLabel = Messages.Data.ContactType.fr
    , notes = "Notes"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , addressForm = Messages.Comp.AddressForm.ja
    , orgUseLabel = Messages.Data.OrgUse.ja
    , shortName = "略称"
    , use = "使用する"
    , useAsCorrespondent = "連絡先として使用する"
    , dontUseForSuggestions = "提案には使用しないでください。"
    , address = "住所"
    , contacts = "連絡先"
    , contactTypeLabel = Messages.Data.ContactType.ja
    , notes = "備考"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , addressForm = Messages.Comp.AddressForm.pt
    , orgUseLabel = Messages.Data.OrgUse.pt
    , shortName = "Nome abreviado"
    , use = "Uso"
    , useAsCorrespondent = "Usar como correspondente"
    , dontUseForSuggestions = "Não usar para sugestões."
    , address = "Endereço"
    , contacts = "Contatos"
    , contactTypeLabel = Messages.Data.ContactType.pt
    , notes = "Notas"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , addressForm = Messages.Comp.AddressForm.zh
    , orgUseLabel = Messages.Data.OrgUse.zh
    , shortName = "簡稱"
    , use = "用途"
    , useAsCorrespondent = "用作往來對象"
    , dontUseForSuggestions = "不要用於建議。"
    , address = "地址"
    , contacts = "聯絡方式"
    , contactTypeLabel = Messages.Data.ContactType.zh
    , notes = "備註"
    }
