{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Page.DefaultDashboard exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Messages.Basics


type alias Texts =
    { basics : Messages.Basics.Texts
    , default : String
    , welcomeName : String
    , welcomeTitle : String
    , welcomeBody : String
    , summaryName : String
    , dueInDays : Int -> String
    , newDocsName : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , default = "Default"
    , welcomeName = "Welcome Message"
    , welcomeTitle = "# Welcome to Docspell"
    , welcomeBody = "Docspell keeps your documents organized."
    , summaryName = "Summary"
    , dueInDays = \n -> "Due in " ++ String.fromInt n ++ " days"
    , newDocsName = "New Documents"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , default = "Standard"
    , welcomeName = "Willkommens-Nachricht"
    , welcomeTitle = "# Willkommen zu Docspell"
    , welcomeBody = "Docspell behält die Übersicht über deine Dokumente."
    , summaryName = "Zahlen"
    , dueInDays = \n -> "Fällig in " ++ String.fromInt n ++ " Tagen"
    , newDocsName = "Neue Dokumente"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , default = "Défaut"
    , welcomeName = "Message de bienvenue"
    , welcomeTitle = "# Bienvenue sur  Docspell"
    , welcomeBody = "Docspell garde vos documents organisés"
    , summaryName = "Résumé"
    , dueInDays = \n -> "Échéance dans " ++ String.fromInt n ++ " jours"
    , newDocsName = "Nouveaux documents"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , default = "デフォルト"
    , welcomeName = "ウェルカムメッセージ"
    , welcomeTitle = "# Docspellへようこそ"
    , welcomeBody = "Docspellはドキュメントを整理します。"
    , summaryName = "概要"
    , dueInDays = \n -> "Due in " ++ String.fromInt n ++ " days"
    , newDocsName = "新しいドキュメント"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , default = "Padrão"
    , welcomeName = "Mensagem de boas-vindas"
    , welcomeTitle = "# Bem-vindo ao Docspell"
    , welcomeBody = "O Docspell mantém seus documentos organizados."
    , summaryName = "Resumo"
    , dueInDays = \n -> "Vence em " ++ String.fromInt n ++ " dias"
    , newDocsName = "Novos documentos"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , default = "預設"
    , welcomeName = "歡迎訊息"
    , welcomeTitle = "# 歡迎使用 Docspell"
    , welcomeBody = "Docspell 協助您整理文件。"
    , summaryName = "摘要"
    , dueInDays = \n -> "將於 " ++ String.fromInt n ++ " 天後到期"
    , newDocsName = "新文件"
    }
