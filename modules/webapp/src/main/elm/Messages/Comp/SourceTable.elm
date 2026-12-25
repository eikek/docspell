{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.SourceTable exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics


type alias Texts =
    { basics : Messages.Basics.Texts
    , abbrev : String
    , enabled : String
    , counter : String
    , priority : String
    , id : String
    , show : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , abbrev = "Abbrev"
    , enabled = "Enabled"
    , counter = "Counter"
    , priority = "Priority"
    , id = "Id"
    , show = "Show"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , abbrev = "Name"
    , enabled = "Aktiviert"
    , counter = "Zähler"
    , priority = "Priorität"
    , id = "ID"
    , show = "Anzeigen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , abbrev = "Abbrev"
    , enabled = "Actif"
    , counter = "Compteur"
    , priority = "Priorité"
    , id = "Id"
    , show = "Montrer"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , abbrev = "略称"
    , enabled = "有効"
    , counter = "カウンター"
    , priority = "優先度"
    , id = "ID"
    , show = "表示"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , abbrev = "Abrev."
    , enabled = "Ativado"
    , counter = "Contador"
    , priority = "Prioridade"
    , id = "ID"
    , show = "Exibir"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , abbrev = "縮寫"
    , enabled = "已啟用"
    , counter = "計數器"
    , priority = "優先順序"
    , id = "ID"
    , show = "顯示"
    }
