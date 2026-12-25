{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.CustomFieldMultiInput exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Comp.CustomFieldInput


type alias Texts =
    { customFieldInput : Messages.Comp.CustomFieldInput.Texts
    }


gb : Texts
gb =
    { customFieldInput = Messages.Comp.CustomFieldInput.gb
    }


de : Texts
de =
    { customFieldInput = Messages.Comp.CustomFieldInput.de
    }


fr : Texts
fr =
    { customFieldInput = Messages.Comp.CustomFieldInput.fr
    }


ja : Texts
ja =
    { customFieldInput = Messages.Comp.CustomFieldInput.ja
    }


pt : Texts
pt =
    { customFieldInput = Messages.Comp.CustomFieldInput.pt
    }


zh : Texts
zh =
    { customFieldInput = Messages.Comp.CustomFieldInput.zh
    }
