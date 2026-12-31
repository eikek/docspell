{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BoxSearchQueryInput exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Messages.Comp.BookmarkDropdown


type alias Texts =
    { bookmarkDropdown : Messages.Comp.BookmarkDropdown.Texts
    , switchToBookmark : String
    , switchToQuery : String
    , searchPlaceholder : String
    }


gb : Texts
gb =
    { bookmarkDropdown = Messages.Comp.BookmarkDropdown.gb
    , switchToBookmark = "Bookmarks"
    , switchToQuery = "Search query"
    , searchPlaceholder = "Search…"
    }


de : Texts
de =
    { bookmarkDropdown = Messages.Comp.BookmarkDropdown.de
    , switchToBookmark = "Bookmarks"
    , switchToQuery = "Suchabfrage"
    , searchPlaceholder = "Abfrage…"
    }


fr : Texts
fr =
    { bookmarkDropdown = Messages.Comp.BookmarkDropdown.fr
    , switchToBookmark = "Favoris"
    , switchToQuery = "Requête de  recherche"
    , searchPlaceholder = "Recherche …"
    }


ja : Texts
ja =
    { bookmarkDropdown = Messages.Comp.BookmarkDropdown.ja
    , switchToBookmark = "ブックマーク"
    , switchToQuery = "検索クエリ"
    , searchPlaceholder = "検索…"
    }


pt : Texts
pt =
    { bookmarkDropdown = Messages.Comp.BookmarkDropdown.pt
    , switchToBookmark = "Marcadores"
    , switchToQuery = "Consulta de busca"
    , searchPlaceholder = "Buscar…"
    }


zh : Texts
zh =
    { bookmarkDropdown = Messages.Comp.BookmarkDropdown.zh
    , switchToBookmark = "書籤"
    , switchToQuery = "搜尋查詢"
    , searchPlaceholder = "搜尋…"
    }
