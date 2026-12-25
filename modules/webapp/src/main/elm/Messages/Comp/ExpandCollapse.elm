{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ExpandCollapse exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )


type alias Texts =
    { showMoreLabel : String
    , showLessLabel : String
    }


gb : Texts
gb =
    { showMoreLabel = "Show More …"
    , showLessLabel = "Show Less …"
    }


de : Texts
de =
    { showMoreLabel = "Mehr …"
    , showLessLabel = "Weniger …"
    }


fr : Texts
fr =
    { showMoreLabel = "Voir plus..."
    , showLessLabel = "Voir moins..."
    }


ja : Texts
ja =
    { showMoreLabel = "もっと見る …"
    , showLessLabel = "閉じる …"
    }


pt : Texts
pt =
    { showMoreLabel = "Mostrar mais …"
    , showLessLabel = "Mostrar menos …"
    }


zh : Texts
zh =
    { showMoreLabel = "顯示更多 …"
    , showLessLabel = "顯示較少 …"
    }
