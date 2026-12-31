{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ScanMailboxTable exposing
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
    , summary : String
    , connection : String
    , folders : String
    , receivedSince : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , summary = "Summary"
    , connection = "Connection"
    , folders = "Folders"
    , receivedSince = "Received Since"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , summary = "Kurzbeschreibung"
    , connection = "Verbindung"
    , folders = "Ordner"
    , receivedSince = "Empfangen seit"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , summary = "Résumé"
    , connection = "Connexion"
    , folders = "Dossiers"
    , receivedSince = "Reçu depuis"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , summary = "概要"
    , connection = "接続"
    , folders = "フォルダ"
    , receivedSince = "受信日:"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , summary = "Resumo"
    , connection = "Conexão"
    , folders = "Pastas"
    , receivedSince = "Recebidos desde"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , summary = "摘要"
    , connection = "連線"
    , folders = "資料夾"
    , receivedSince = "接收時間起"
    }
