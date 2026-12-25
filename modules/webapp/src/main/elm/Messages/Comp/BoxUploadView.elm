{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BoxUploadView exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Messages.Comp.UploadForm


type alias Texts =
    { uploadForm : Messages.Comp.UploadForm.Texts
    , moreOptions : String
    }


gb : Texts
gb =
    { uploadForm = Messages.Comp.UploadForm.gb
    , moreOptions = "More options…"
    }


de : Texts
de =
    { uploadForm = Messages.Comp.UploadForm.de
    , moreOptions = "More options…"
    }


fr : Texts
fr =
    { uploadForm = Messages.Comp.UploadForm.fr
    , moreOptions = "Plus d'options..."
    }


ja : Texts
ja =
    { uploadForm = Messages.Comp.UploadForm.ja
    , moreOptions = "その他のオプション…"
    }


pt : Texts
pt =
    { uploadForm = Messages.Comp.UploadForm.pt
    , moreOptions = "Mais opções…"
    }


zh : Texts
zh =
    { uploadForm = Messages.Comp.UploadForm.zh
    , moreOptions = "更多選項…"
    }
