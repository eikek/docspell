{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemMail exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Http
import Messages.Basics
import Messages.Comp.HttpError


type alias Texts =
    { basics : Messages.Basics.Texts
    , httpError : Http.Error -> String
    , selectConnection : String
    , sendVia : String
    , recipients : String
    , ccRecipients : String
    , bccRecipients : String
    , subject : String
    , body : String
    , includeAllAttachments : String
    , connectionMissing : String
    , sendLabel : String
    , moreRecipients : String
    , lessRecipients : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , selectConnection = "Select connection..."
    , sendVia = "Send via"
    , recipients = "Recipient(s)"
    , ccRecipients = "CC"
    , bccRecipients = "BCC"
    , subject = "Subject"
    , body = "Body"
    , includeAllAttachments = "Include all item attachments"
    , connectionMissing = "No E-Mail connections configured. Goto user settings to add one."
    , sendLabel = "Send"
    , moreRecipients = "More…"
    , lessRecipients = "Less…"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , selectConnection = "Verbindung wählen..."
    , sendVia = "Senden via"
    , recipients = "Empfänger"
    , ccRecipients = "CC"
    , bccRecipients = "BCC"
    , subject = "Betreff"
    , body = "Inhalt"
    , includeAllAttachments = "Alle Anhänge mit einfügen"
    , connectionMissing = "Keine E-Mail-Verbindung definiert. Gehe zu den Benutzereinstellungen und füge eine hinzu."
    , sendLabel = "Senden"
    , moreRecipients = "Weitere…"
    , lessRecipients = "Weniger…"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , selectConnection = "Selectionner la connexion..."
    , sendVia = "Envoyer via"
    , recipients = "Destinataire(s)"
    , ccRecipients = "CC"
    , bccRecipients = "BCC"
    , subject = "Sujet"
    , body = "Corps"
    , includeAllAttachments = "Inclure toutes les pièces-jointes"
    , connectionMissing = "Aucune connection E-mail configurée. Pour en ajouter, aller dans Paramètres utilisateur."
    , sendLabel = "Envoyer"
    , moreRecipients = "Plus…"
    , lessRecipients = "Moins…"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , selectConnection = "接続を選択..."
    , sendVia = "送信方法"
    , recipients = "宛先"
    , ccRecipients = "CC"
    , bccRecipients = "BCC"
    , subject = "件名"
    , body = "本文"
    , includeAllAttachments = "すべての項目の添付ファイルを含める"
    , connectionMissing = "E-Mail接続が設定されていません。ユーザー設定から追加してください。"
    , sendLabel = "送信"
    , moreRecipients = "もっと見る…"
    , lessRecipients = "閉じる…"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , selectConnection = "Selecionar conexão..."
    , sendVia = "Enviar via"
    , recipients = "Destinatário(s)"
    , ccRecipients = "CC"
    , bccRecipients = "CCO"
    , subject = "Assunto"
    , body = "Corpo da mensagem"
    , includeAllAttachments = "Incluir todos os anexos do item"
    , connectionMissing = "Nenhuma conexão de e-mail configurada. Vá para as configurações do usuário para adicionar uma."
    , sendLabel = "Enviar"
    , moreRecipients = "Mais…"
    , lessRecipients = "Menos…"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , selectConnection = "選擇連線…"
    , sendVia = "傳送方式"
    , recipients = "收件者"
    , ccRecipients = "副本"
    , bccRecipients = "密件副本"
    , subject = "主旨"
    , body = "內容"
    , includeAllAttachments = "包含文件的所有附件"
    , connectionMissing = "尚未設定電子郵件連線。請前往使用者設定新增。"
    , sendLabel = "傳送"
    , moreRecipients = "更多…"
    , lessRecipients = "較少…"
    }
