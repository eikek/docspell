{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.NotificationMailForm exposing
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
    , selectConnection : String
    , sendVia : String
    , sendViaInfo : String
    , recipients : String
    , recipientsInfo : String
    , recipientsRequired : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , selectConnection = "Select connection..."
    , sendVia = "Send via"
    , sendViaInfo = "The SMTP connection to use when sending notification mails."
    , recipients = "Recipient(s)"
    , recipientsInfo = "One or more mail addresses, confirm each by pressing 'Return'."
    , recipientsRequired = "At least one recipient is required."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , selectConnection = "Verbindung auswählen…"
    , sendVia = "Senden via"
    , sendViaInfo = "Die SMTP-Verbindung, die zum Senden der Benachrichtigungs-E-Mails verwendet werden soll."
    , recipients = "Empfänger"
    , recipientsInfo = "Eine oder mehrere E-Mail-Adressen, jede mit 'Eingabe' bestätigen."
    , recipientsRequired = "Mindestens ein Empfänger muss angegeben werden."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , selectConnection = "Sélectionner  la connexion..."
    , sendVia = "Envoyer via"
    , sendViaInfo = "La connexion SMTP à utiliser pour envoyer les notifications par mail."
    , recipients = "Destinataire(s)"
    , recipientsInfo = "Une ou plusieurs adresses mail, confirmer chacune en pressant 'Entrée'"
    , recipientsRequired = "Au moins un destinataire est requis"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , selectConnection = "接続を選択..."
    , sendVia = "送信方法"
    , sendViaInfo = "通知メールを送信する際に使用するSMTP接続です。"
    , recipients = "宛先"
    , recipientsInfo = "1つ以上のメールアドレスを入力してください。各アドレスの入力後は「Return」キーを押して確定します。"
    , recipientsRequired = "少なくとも1つの宛先が必要です。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , selectConnection = "Selecionar conexão..."
    , sendVia = "Enviar via"
    , sendViaInfo = "A conexão SMTP a ser usada ao enviar e-mails de notificação."
    , recipients = "Destinatário(s)"
    , recipientsInfo = "Um ou mais endereços de e-mail, confirme cada um pressionando 'Enter'."
    , recipientsRequired = "É necessário pelo menos um destinatário."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , selectConnection = "選擇連線…"
    , sendVia = "傳送方式"
    , sendViaInfo = "傳送通知郵件時使用的 SMTP 連線。"
    , recipients = "收件者"
    , recipientsInfo = "一個或多個郵件地址，每輸入一個請按「Enter」確認。"
    , recipientsRequired = "至少需要一位收件者。"
    }
