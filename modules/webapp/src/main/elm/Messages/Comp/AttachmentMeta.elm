{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.AttachmentMeta exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Basics
import Messages.Comp.HttpError
import Messages.DateFormat as DF
import Messages.UiLanguage


type alias Texts =
    { basics : Messages.Basics.Texts
    , httpError : Http.Error -> String
    , extractedMetadata : String
    , content : String
    , labels : String
    , proposals : String
    , correspondentOrg : String
    , correspondentPerson : String
    , concerningPerson : String
    , concerningEquipment : String
    , itemDate : String
    , itemDueDate : String
    , formatDateShort : Int -> String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , extractedMetadata = "Extracted Meta Data"
    , content = "Content"
    , labels = "Labels"
    , proposals = "Proposals"
    , correspondentOrg = "Correspondent Organization"
    , correspondentPerson = "Correspondent Person"
    , concerningPerson = "Concerning Person"
    , concerningEquipment = "Concerning Equipment"
    , itemDate = "Item Date"
    , itemDueDate = "Item Due Date"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.English tz
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , extractedMetadata = "Extrahierte Metadaten"
    , content = "Inhalt"
    , labels = "Label"
    , proposals = "Vorschläge"
    , correspondentOrg = "Korrespondierende Organisation"
    , correspondentPerson = "Korrespondierende Person"
    , concerningPerson = "Betreffende Person"
    , concerningEquipment = "Betreffende Ausstattung"
    , itemDate = "Datum"
    , itemDueDate = "Fälligkeitsdatum"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.German tz
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , extractedMetadata = "Métadonnées extraites"
    , content = "Contenu"
    , labels = "Labels"
    , proposals = "Propositions"
    , correspondentOrg = "Organisation correspondante"
    , correspondentPerson = "Personne correspondante"
    , concerningPerson = "Personne concernée"
    , concerningEquipment = "Equipment concerné"
    , itemDate = "Date du document"
    , itemDueDate = "Date d'échéance"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.French tz
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , extractedMetadata = "抽出されたメタデータ"
    , content = "内容"
    , labels = "ラベル"
    , proposals = "提案"
    , correspondentOrg = "対応組織"
    , correspondentPerson = "対応者"
    , concerningPerson = "人物に関する"
    , concerningEquipment = "機器に関する"
    , itemDate = "アイテム日付"
    , itemDueDate = "アイテム期限"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Japanese tz
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , extractedMetadata = "Metadados extraídos"
    , content = "Conteúdo"
    , labels = "Etiquetas"
    , proposals = "Sugestões"
    , correspondentOrg = "Organização correspondente"
    , correspondentPerson = "Pessoa correspondente"
    , concerningPerson = "Pessoa referente"
    , concerningEquipment = "Equipamento referente"
    , itemDate = "Data do item"
    , itemDueDate = "Data de vencimento do item"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Portuguese tz
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , extractedMetadata = "擷取的中繼資料"
    , content = "內容"
    , labels = "標籤"
    , proposals = "建議"
    , correspondentOrg = "往來組織"
    , correspondentPerson = "往來人員"
    , concerningPerson = "相關人員"
    , concerningEquipment = "相關設備"
    , itemDate = "文件日期"
    , itemDueDate = "文件到期日"
    , formatDateShort = DF.formatDateShort Messages.UiLanguage.Chinese tz
    }
