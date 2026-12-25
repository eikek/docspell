{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemDetail.Notes exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics
import Messages.Comp.MarkdownInput


type alias Texts =
    { basics : Messages.Basics.Texts
    , notes : String
    , preview : String
    , supportsMarkdown : String
    , markdownInput : Messages.Comp.MarkdownInput.Texts
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , notes = "Notes"
    , preview = "Preview"
    , supportsMarkdown = "Supports Markdown"
    , markdownInput = Messages.Comp.MarkdownInput.gb
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , notes = "Notizen"
    , preview = "Vorschau"
    , supportsMarkdown = "Unterstützt Markdown"
    , markdownInput = Messages.Comp.MarkdownInput.de
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , notes = "Notes"
    , preview = "Aperçu"
    , supportsMarkdown = "Markdown supporté"
    , markdownInput = Messages.Comp.MarkdownInput.fr
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , notes = "Notas"
    , preview = "Pré-visualização"
    , supportsMarkdown = "Suporta Markdown"
    , markdownInput = Messages.Comp.MarkdownInput.pt
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , notes = "メモ"
    , preview = "プレビュー"
    , supportsMarkdown = "Markdown対応"
    , markdownInput = Messages.Comp.MarkdownInput.ja
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , notes = "備註"
    , preview = "預覽"
    , supportsMarkdown = "支援 Markdown"
    , markdownInput = Messages.Comp.MarkdownInput.zh
    }
