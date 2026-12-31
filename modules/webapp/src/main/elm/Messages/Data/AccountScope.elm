{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.AccountScope exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Data.AccountScope exposing (AccountScope)


type alias Texts =
    AccountScope -> String


gb : Texts
gb =
    Data.AccountScope.fold "Personal" "Collective"


de : Texts
de =
    Data.AccountScope.fold "Persönlich" "Kollektiv"


fr : Texts
fr =
    Data.AccountScope.fold "Personnel" "Groupe"


ja : Texts
ja =
    Data.AccountScope.fold "Personal" "コレクション"


pt : Texts
pt =
    Data.AccountScope.fold "Pessoal" "Coletivo"


zh : Texts
zh =
    Data.AccountScope.fold "個人" "群組"
