{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.FolderManage exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Messages.Basics
import Messages.Comp.FolderDetail
import Messages.Comp.FolderTable


type alias Texts =
    { basics : Messages.Basics.Texts
    , folderDetail : Messages.Comp.FolderDetail.Texts
    , folderTable : Messages.Comp.FolderTable.Texts
    , showOwningFoldersOnly : String
    , createNewFolder : String
    , newFolder : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , folderDetail = Messages.Comp.FolderDetail.gb
    , folderTable = Messages.Comp.FolderTable.gb tz
    , showOwningFoldersOnly = "Show owning folders only"
    , createNewFolder = "Create a new folder"
    , newFolder = "New Folder"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , folderDetail = Messages.Comp.FolderDetail.de
    , folderTable = Messages.Comp.FolderTable.de tz
    , showOwningFoldersOnly = "Nur besitzende Ordner anzeigen"
    , createNewFolder = "Neuen Ordner anlegen"
    , newFolder = "Neuer Ordner"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , folderDetail = Messages.Comp.FolderDetail.fr
    , folderTable = Messages.Comp.FolderTable.fr tz
    , showOwningFoldersOnly = "Afficher seulement les dossiers dont vous êtes propriétaire"
    , createNewFolder = "Créer un nouveau dossier"
    , newFolder = "Nouveau dossier"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , folderDetail = Messages.Comp.FolderDetail.ja
    , folderTable = Messages.Comp.FolderTable.ja tz
    , showOwningFoldersOnly = "所有フォルダーのみを表示"
    , createNewFolder = "新しいフォルダを作成"
    , newFolder = "新しいフォルダ"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , folderDetail = Messages.Comp.FolderDetail.pt
    , folderTable = Messages.Comp.FolderTable.pt tz
    , showOwningFoldersOnly = "Mostrar apenas pastas próprias"
    , createNewFolder = "Criar nova pasta"
    , newFolder = "Nova pasta"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , folderDetail = Messages.Comp.FolderDetail.zh
    , folderTable = Messages.Comp.FolderTable.zh tz
    , showOwningFoldersOnly = "僅顯示我擁有的資料夾"
    , createNewFolder = "建立新資料夾"
    , newFolder = "新增資料夾"
    }
