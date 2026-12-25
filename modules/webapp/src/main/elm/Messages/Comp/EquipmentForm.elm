{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.EquipmentForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.EquipmentUse exposing (EquipmentUse)
import Messages.Basics
import Messages.Data.EquipmentUse


type alias Texts =
    { basics : Messages.Basics.Texts
    , use : String
    , useAsConcerning : String
    , useNotSuggestions : String
    , equipmentUseLabel : EquipmentUse -> String
    , notes : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , use = "Use"
    , useAsConcerning = "Use as concerning equipment"
    , useNotSuggestions = "Do not use for suggestions."
    , equipmentUseLabel = Messages.Data.EquipmentUse.gb
    , notes = "Notes"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , use = "Art"
    , useAsConcerning = "Als betreffende Ausstattung verwenden"
    , useNotSuggestions = "Nicht für Vorschläge verwenden"
    , equipmentUseLabel = Messages.Data.EquipmentUse.de
    , notes = "Notizen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , use = "Rôle"
    , useAsConcerning = "Equipement concerné"
    , useNotSuggestions = "Ignorer dans les suggestions."
    , equipmentUseLabel = Messages.Data.EquipmentUse.fr
    , notes = "Notes"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , use = "使用"
    , useAsConcerning = "関連機器として使用"
    , useNotSuggestions = "提案には使用しないでください。"
    , equipmentUseLabel = Messages.Data.EquipmentUse.ja
    , notes = "備考"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , use = "Uso"
    , useAsConcerning = "Usar como equipamento referenciado"
    , useNotSuggestions = "Não usar para sugestões."
    , equipmentUseLabel = Messages.Data.EquipmentUse.pt
    , notes = "Observações"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , use = "用途"
    , useAsConcerning = "用作相關設備"
    , useNotSuggestions = "不要用於建議。"
    , equipmentUseLabel = Messages.Data.EquipmentUse.zh
    , notes = "備註"
    }
