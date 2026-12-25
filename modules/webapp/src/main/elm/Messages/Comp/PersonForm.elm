{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.PersonForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.ContactType exposing (ContactType)
import Data.PersonUse exposing (PersonUse)
import Messages.Basics
import Messages.Comp.AddressForm
import Messages.Data.ContactType
import Messages.Data.PersonUse


type alias Texts =
    { basics : Messages.Basics.Texts
    , addressForm : Messages.Comp.AddressForm.Texts
    , personUseLabel : PersonUse -> String
    , useOfPerson : String
    , useAsConcerningOnly : String
    , useAsCorrespondentOnly : String
    , useAsBoth : String
    , dontUseForSuggestions : String
    , chooseAnOrg : String
    , address : String
    , contacts : String
    , contactTypeLabel : ContactType -> String
    , notes : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , addressForm = Messages.Comp.AddressForm.gb
    , personUseLabel = Messages.Data.PersonUse.gb
    , useOfPerson = "Use of this person"
    , useAsConcerningOnly = "Use as concerning person only"
    , useAsCorrespondentOnly = "Use as correspondent person only"
    , useAsBoth = "Use as both concerning or correspondent person"
    , dontUseForSuggestions = "Do not use for suggestions."
    , chooseAnOrg = "Choose an organization"
    , address = "Address"
    , contacts = "Contacts"
    , contactTypeLabel = Messages.Data.ContactType.gb
    , notes = "Notes"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , addressForm = Messages.Comp.AddressForm.de
    , personUseLabel = Messages.Data.PersonUse.de
    , useOfPerson = "Wie diese Person verwendet werden soll"
    , useAsConcerningOnly = "Nur als betreffende Person verwenden"
    , useAsCorrespondentOnly = "Nur als Korrespondent verwenden"
    , useAsBoth = "Als Betreffend und Korrespondent verwenden"
    , dontUseForSuggestions = "Nicht für Vorschläge verwenden"
    , chooseAnOrg = "Wähle eine Organisation"
    , address = "Addresse"
    , contacts = "Kontakte"
    , contactTypeLabel = Messages.Data.ContactType.de
    , notes = "Notizen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , addressForm = Messages.Comp.AddressForm.fr
    , personUseLabel = Messages.Data.PersonUse.fr
    , useOfPerson = "Rôle de cette personne"
    , useAsConcerningOnly = "Concernée uniquement"
    , useAsCorrespondentOnly = "Correspondante uniquement"
    , useAsBoth = "Concernée et correspondante"
    , dontUseForSuggestions = "ignorer des suggestions."
    , chooseAnOrg = "Choisir une organisation"
    , address = "Addresse"
    , contacts = "Contacts"
    , contactTypeLabel = Messages.Data.ContactType.fr
    , notes = "Notes"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , addressForm = Messages.Comp.AddressForm.ja
    , personUseLabel = Messages.Data.PersonUse.ja
    , useOfPerson = "この人物の使用目的"
    , useAsConcerningOnly = "関係者としてのみ使用"
    , useAsCorrespondentOnly = "通信相手としてのみ使用"
    , useAsBoth = "関係者および通信相手の両方として使用"
    , dontUseForSuggestions = "提案には使用しないでください。"
    , chooseAnOrg = "組織を選択してください"
    , address = "住所"
    , contacts = "連絡先"
    , contactTypeLabel = Messages.Data.ContactType.ja
    , notes = "備考"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , addressForm = Messages.Comp.AddressForm.pt
    , personUseLabel = Messages.Data.PersonUse.pt
    , useOfPerson = "Uso desta pessoa"
    , useAsConcerningOnly = "Usar apenas como pessoa referenciada"
    , useAsCorrespondentOnly = "Usar apenas como correspondente"
    , useAsBoth = "Usar como ambas (pessoa referenciada e correspondente)"
    , dontUseForSuggestions = "Não usar para sugestões."
    , chooseAnOrg = "Escolha uma organização"
    , address = "Endereço"
    , contacts = "Contatos"
    , contactTypeLabel = Messages.Data.ContactType.pt
    , notes = "Notas"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , addressForm = Messages.Comp.AddressForm.zh
    , personUseLabel = Messages.Data.PersonUse.zh
    , useOfPerson = "此人員的用途"
    , useAsConcerningOnly = "僅用作相關人員"
    , useAsCorrespondentOnly = "僅用作往來人員"
    , useAsBoth = "用作相關人員或往來人員"
    , dontUseForSuggestions = "不要用於建議。"
    , chooseAnOrg = "選擇組織"
    , address = "地址"
    , contacts = "聯絡方式"
    , contactTypeLabel = Messages.Data.ContactType.zh
    , notes = "備註"
    }
