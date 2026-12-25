{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.SearchStatsView exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )


type alias Texts =
    { items : String
    , count : String
    , sum : String
    , avg : String
    , min : String
    , max : String
    }


gb : Texts
gb =
    { items = "Items"
    , count = "Count"
    , sum = "Sum"
    , avg = "Avg"
    , min = "Min"
    , max = "Max"
    }


de : Texts
de =
    { items = "Dokumente"
    , count = "Anzahl"
    , sum = "Summe"
    , avg = "Durchschnitt"
    , min = "Minimum"
    , max = "Maximum"
    }


fr : Texts
fr =
    { items = "Documents"
    , count = "Nombre"
    , sum = "Somme"
    , avg = "Moyenne"
    , min = "Min"
    , max = "Max"
    }


ja : Texts
ja =
    { items = "アイテム"
    , count = "件数"
    , sum = "合計"
    , avg = "平均"
    , min = "最小"
    , max = "最大"
    }


pt : Texts
pt =
    { items = "Itens"
    , count = "Contagem"
    , sum = "Soma"
    , avg = "Média"
    , min = "Mín"
    , max = "Máx"
    }


zh : Texts
zh =
    { items = "文件"
    , count = "數量"
    , sum = "總和"
    , avg = "平均"
    , min = "最小"
    , max = "最大"
    }
