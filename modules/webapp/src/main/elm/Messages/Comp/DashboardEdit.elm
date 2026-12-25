{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.DashboardEdit exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Messages.Basics
import Messages.Comp.BoxEdit
import Messages.Data.AccountScope
import Messages.Data.BoxContent


type alias Texts =
    { boxView : Messages.Comp.BoxEdit.Texts
    , boxContent : Messages.Data.BoxContent.Texts
    , basics : Messages.Basics.Texts
    , accountScope : Messages.Data.AccountScope.Texts
    , namePlaceholder : String
    , columns : String
    , dashboardBoxes : String
    , newBox : String
    , defaultDashboard : String
    , gap : String
    }


gb : Texts
gb =
    { boxView = Messages.Comp.BoxEdit.gb
    , boxContent = Messages.Data.BoxContent.gb
    , basics = Messages.Basics.gb
    , accountScope = Messages.Data.AccountScope.gb
    , namePlaceholder = "Dashboard name"
    , columns = "Columns"
    , dashboardBoxes = "Dashboard Boxes"
    , newBox = "New box"
    , defaultDashboard = "Default Dashboard"
    , gap = "Gap"
    }


de : Texts
de =
    { boxView = Messages.Comp.BoxEdit.de
    , boxContent = Messages.Data.BoxContent.de
    , basics = Messages.Basics.de
    , accountScope = Messages.Data.AccountScope.de
    , namePlaceholder = "Dashboardname"
    , columns = "Spalten"
    , dashboardBoxes = "Dashboard Kacheln"
    , newBox = "Neue Kachel"
    , defaultDashboard = "Standard Dashboard"
    , gap = "Abstand"
    }


fr : Texts
fr =
    { boxView = Messages.Comp.BoxEdit.fr
    , boxContent = Messages.Data.BoxContent.fr
    , basics = Messages.Basics.fr
    , accountScope = Messages.Data.AccountScope.fr
    , namePlaceholder = "Nom du  tableau de bord "
    , columns = "Colonnes"
    , dashboardBoxes = "Boites du tableau de bord"
    , newBox = "Nouvelle boite"
    , defaultDashboard = "Tableau de bord par défaut"
    , gap = "Espace"
    }


ja : Texts
ja =
    { boxView = Messages.Comp.BoxEdit.ja
    , boxContent = Messages.Data.BoxContent.ja
    , basics = Messages.Basics.ja
    , accountScope = Messages.Data.AccountScope.ja
    , namePlaceholder = "ダッシュボード名"
    , columns = "列"
    , dashboardBoxes = "ダッシュボードボックス"
    , newBox = "新規ボックス"
    , defaultDashboard = "デフォルトのダッシュボード"
    , gap = "間隔"
    }


pt : Texts
pt =
    { boxView = Messages.Comp.BoxEdit.pt
    , boxContent = Messages.Data.BoxContent.pt
    , basics = Messages.Basics.pt
    , accountScope = Messages.Data.AccountScope.pt
    , namePlaceholder = "Nome do dashboard"
    , columns = "Colunas"
    , dashboardBoxes = "Blocos do dashboard"
    , newBox = "Novo bloco"
    , defaultDashboard = "Dashboard padrão"
    , gap = "Espaçamento"
    }


zh : Texts
zh =
    { boxView = Messages.Comp.BoxEdit.zh
    , boxContent = Messages.Data.BoxContent.zh
    , basics = Messages.Basics.zh
    , accountScope = Messages.Data.AccountScope.zh
    , namePlaceholder = "儀表板名稱"
    , columns = "欄數"
    , dashboardBoxes = "儀表板區塊"
    , newBox = "新增區塊"
    , defaultDashboard = "預設儀表板"
    , gap = "間距"
    }
