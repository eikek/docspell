{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.SentMails exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Messages.DateFormat as DF
import Messages.UiLanguage


type alias Texts =
    { from : String
    , date : String
    , recipients : String
    , subject : String
    , sent : String
    , sender : String
    , formatDateTime : Int -> String
    }


gb : TimeZone -> Texts
gb tz =
    { from = "From"
    , date = "Date"
    , recipients = "Recipients"
    , subject = "Subject"
    , sent = "Sent"
    , sender = "Sender"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.English tz
    }


de : TimeZone -> Texts
de tz =
    { from = "Von"
    , date = "Datum"
    , recipients = "Empfänger"
    , subject = "Betreff"
    , sent = "Gesendet"
    , sender = "Absender"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.German tz
    }


fr : TimeZone -> Texts
fr tz =
    { from = "De"
    , date = "Date"
    , recipients = "Destinataires"
    , subject = "Sujet"
    , sent = "Envoyé"
    , sender = "Expéditeur"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.French tz
    }


ja : TimeZone -> Texts
ja tz =
    { from = "差出人"
    , date = "日付"
    , recipients = "受信者"
    , subject = "件名"
    , sent = "送信済み"
    , sender = "送信者"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Japanese tz
    }


pt : TimeZone -> Texts
pt tz =
    { from = "De"
    , date = "Data"
    , recipients = "Destinatários"
    , subject = "Assunto"
    , sent = "Enviado"
    , sender = "Remetente"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Portuguese tz
    }


zh : TimeZone -> Texts
zh tz =
    { from = "寄件者"
    , date = "日期"
    , recipients = "收件者"
    , subject = "主旨"
    , sent = "已寄出"
    , sender = "寄件者"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Chinese tz
    }
