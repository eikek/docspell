{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.EmailSettingsForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.SSLType exposing (SSLType)
import Messages.Basics
import Messages.Data.SSLType


type alias Texts =
    { basics : Messages.Basics.Texts
    , sslTypeLabel : SSLType -> String
    , connectionPlaceholder : String
    , connectionNameInfo : String
    , smtpHost : String
    , smtpHostPlaceholder : String
    , smtpPort : String
    , smtpUser : String
    , smtpUserPlaceholder : String
    , smtpPassword : String
    , smtpPasswordPlaceholder : String
    , fromAddress : String
    , fromAddressPlaceholder : String
    , replyTo : String
    , replyToPlaceholder : String
    , ssl : String
    , ignoreCertCheck : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , sslTypeLabel = Messages.Data.SSLType.gb
    , connectionPlaceholder = "Connection name, e.g. 'gmail.com'"
    , connectionNameInfo = "The connection name must not contain whitespace or special characters."
    , smtpHost = "SMTP Host"
    , smtpHostPlaceholder = "SMTP host name, e.g. 'mail.gmail.com'"
    , smtpPort = "SMTP Port"
    , smtpUser = "SMTP User"
    , smtpUserPlaceholder = "SMTP Username, e.g. 'your.name@gmail.com'"
    , smtpPassword = "SMTP Password"
    , smtpPasswordPlaceholder = "Password"
    , fromAddress = "From Address"
    , fromAddressPlaceholder = "Sender E-Mail address"
    , replyTo = "Reply-To"
    , replyToPlaceholder = "Optional Reply-To E-Mail address"
    , ssl = "SSL"
    , ignoreCertCheck = "Ignore certificate check"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , sslTypeLabel = Messages.Data.SSLType.de
    , connectionPlaceholder = "Name der Verbindung, z.B. 'gmail.com'"
    , connectionNameInfo = "Der Name muss eine gültige ID sein, es dürfen keine Leer- oder Sonderzeichen verwendet werden."
    , smtpHost = "SMTP-Server"
    , smtpHostPlaceholder = "SMTP-Server, z.B. 'mail.gmail.com'"
    , smtpPort = "SMTP-Port"
    , smtpUser = "SMTP-Benutzer"
    , smtpUserPlaceholder = "SMTP-Benutzername, z.B. 'your.name@gmail.com'"
    , smtpPassword = "SMTP-Passwort"
    , smtpPasswordPlaceholder = "Passwort"
    , fromAddress = "Absenderadresse"
    , fromAddressPlaceholder = "E-Mail-Adresse des Absenders"
    , replyTo = "Antwort an"
    , replyToPlaceholder = "Optionale Antwortadresse"
    , ssl = "SSL"
    , ignoreCertCheck = "Zertifikatsprüfung ignorieren"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , sslTypeLabel = Messages.Data.SSLType.fr
    , connectionPlaceholder = "Nom de la connection ex: 'gmail.com'"
    , connectionNameInfo = "Le nom ne doit pas comprendre d'espace ou de caractères spéciaux."
    , smtpHost = "Hôte SMTP"
    , smtpHostPlaceholder = "SMTP hostname ex: 'mail.gmail.com'"
    , smtpPort = "Port SMTP"
    , smtpUser = "Identifiant SMTP"
    , smtpUserPlaceholder = "identifiant SMTP, ex: 'your.name@gmail.com'"
    , smtpPassword = "Mot de passe SMTP"
    , smtpPasswordPlaceholder = "Mot de passe"
    , fromAddress = "De"
    , fromAddressPlaceholder = "Email de l'expéditeur"
    , replyTo = "Répondre à"
    , replyToPlaceholder = "Adresse de réponse optionnelle"
    , ssl = "SSL"
    , ignoreCertCheck = "Ignorer la vérification des certificats"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , sslTypeLabel = Messages.Data.SSLType.ja
    , connectionPlaceholder = "接続名（例: 'gmail.com'）"
    , connectionNameInfo = "接続名には空白や特殊文字を含めないでください。"
    , smtpHost = "SMTPホスト"
    , smtpHostPlaceholder = "SMTPホスト名（例: 'mail.gmail.com'）"
    , smtpPort = "SMTPポート"
    , smtpUser = "SMTPユーザー"
    , smtpUserPlaceholder = "SMTPユーザー名（例: 'your.name@gmail.com'）"
    , smtpPassword = "SMTPパスワード"
    , smtpPasswordPlaceholder = "パスワード"
    , fromAddress = "送信元アドレス"
    , fromAddressPlaceholder = "送信元Eメールアドレス"
    , replyTo = "返信先"
    , replyToPlaceholder = "任意：返信先Eメールアドレス"
    , ssl = "SSL"
    , ignoreCertCheck = "証明書チェックを無視する"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , sslTypeLabel = Messages.Data.SSLType.pt
    , connectionPlaceholder = "Nome da conexão, ex.: 'gmail.com'"
    , connectionNameInfo = "O nome da conexão não deve conter espaços em branco ou caracteres especiais."
    , smtpHost = "Host SMTP"
    , smtpHostPlaceholder = "Nome do host SMTP, ex.: 'mail.gmail.com'"
    , smtpPort = "Porta SMTP"
    , smtpUser = "Usuário SMTP"
    , smtpUserPlaceholder = "Nome de usuário SMTP, ex.: 'seu.nome@gmail.com'"
    , smtpPassword = "Senha SMTP"
    , smtpPasswordPlaceholder = "Senha"
    , fromAddress = "Endereço do remetente"
    , fromAddressPlaceholder = "Endereço de e-mail do remetente"
    , replyTo = "Responder a"
    , replyToPlaceholder = "Endereço de e-mail de resposta opcional"
    , ssl = "SSL"
    , ignoreCertCheck = "Ignorar verificação de certificado"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , sslTypeLabel = Messages.Data.SSLType.zh
    , connectionPlaceholder = "連線名稱，例如 'gmail.com'"
    , connectionNameInfo = "連線名稱不得包含空白或特殊字元。"
    , smtpHost = "SMTP 主機"
    , smtpHostPlaceholder = "SMTP 主機名稱，例如 'mail.gmail.com'"
    , smtpPort = "SMTP 連接埠"
    , smtpUser = "SMTP 使用者"
    , smtpUserPlaceholder = "SMTP 使用者名稱，例如 'your.name@gmail.com'"
    , smtpPassword = "SMTP 密碼"
    , smtpPasswordPlaceholder = "密碼"
    , fromAddress = "寄件地址"
    , fromAddressPlaceholder = "寄件者電子郵件地址"
    , replyTo = "回覆地址"
    , replyToPlaceholder = "選填的回覆電子郵件地址"
    , ssl = "SSL"
    , ignoreCertCheck = "忽略憑證檢查"
    }
