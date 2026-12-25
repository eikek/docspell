{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.App exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )


type alias Texts =
    { collectiveProfile : String
    , userProfile : String
    , lightDark : String
    , logout : String
    , items : String
    , manageData : String
    , uploadFiles : String
    , processingQueue : String
    , newInvites : String
    , help : String
    , newItemsArrived : String
    , dashboard : String
    }


gb : Texts
gb =
    { collectiveProfile = "Collective Profile"
    , userProfile = "User Profile"
    , lightDark = "Light/Dark"
    , logout = "Logout"
    , items = "Items"
    , manageData = "Manage Data"
    , uploadFiles = "Upload Files"
    , processingQueue = "Processing Queue"
    , newInvites = "New Invites"
    , help = "Help"
    , newItemsArrived = "New items arrived!"
    , dashboard = "Dashboard"
    }


de : Texts
de =
    { collectiveProfile = "Kollektivprofil"
    , userProfile = "Benutzerprofil"
    , lightDark = "Hell/Dunkel"
    , logout = "Abmelden"
    , items = "Dokumente"
    , manageData = "Daten verwalten"
    , uploadFiles = "Dateien hochladen"
    , processingQueue = "Verarbeitung"
    , newInvites = "Neue Einladung"
    , help = "Hilfe (English)"
    , newItemsArrived = "Neue Dokumente eingetroffen!"
    , dashboard = "Dashboard"
    }


fr : Texts
fr =
    { collectiveProfile = "Profile groupe"
    , userProfile = "Profile utilisateur"
    , lightDark = "Clair/Sombre"
    , logout = "Déconnexion "
    , items = "Documents"
    , manageData = "Gérer les métadonnées"
    , uploadFiles = "Envoyer des documents"
    , processingQueue = "File de traitement"
    , newInvites = "Nouvelles invitations"
    , help = "Aide"
    , newItemsArrived = "De nouveaux documents sont arrivés!"
    , dashboard = "Tableau de bord"
    }


ja : Texts
ja =
    { collectiveProfile = "団体プロフィール"
    , userProfile = "ユーザープロフィール"
    , lightDark = "ライト/ダーク"
    , logout = "ログアウト"
    , items = "アイテム"
    , manageData = "データの管理"
    , uploadFiles = "ファイルのアップロード"
    , processingQueue = "処理キュー"
    , newInvites = "新しい招待"
    , help = "ヘルプ"
    , newItemsArrived = "新しいアイテムが届きました！"
    , dashboard = "ダッシュボード"
    }


pt : Texts
pt =
    { collectiveProfile = "Perfil do Coletivo"
    , userProfile = "Perfil do Usuário"
    , lightDark = "Claro/Escuro"
    , logout = "Sair"
    , items = "Itens"
    , manageData = "Gerenciar Dados"
    , uploadFiles = "Enviar Arquivos"
    , processingQueue = "Fila de Processamento"
    , newInvites = "Novos convites"
    , help = "Ajuda"
    , newItemsArrived = "Novos itens chegaram!"
    , dashboard = "Painel"
    }


zh : Texts
zh =
    { collectiveProfile = "群組資料"
    , userProfile = "使用者資料"
    , lightDark = "淺色／深色"
    , logout = "登出"
    , items = "文件"
    , manageData = "管理資料"
    , uploadFiles = "上傳檔案"
    , processingQueue = "處理佇列"
    , newInvites = "新增邀請"
    , help = "說明"
    , newItemsArrived = "有新文件送達！"
    , dashboard = "儀表板"
    }
