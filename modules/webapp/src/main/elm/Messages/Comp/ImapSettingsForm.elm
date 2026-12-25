{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ImapSettingsForm exposing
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
    , connectionNamePlaceholder : String
    , connectionNameInfo : String
    , imapHost : String
    , imapHostPlaceholder : String
    , imapPort : String
    , imapUser : String
    , imapUserPlaceholder : String
    , imapPassword : String
    , imapPasswordPlaceholder : String
    , ssl : String
    , ignoreCertCheck : String
    , enableOAuth2 : String
    , oauth2Info : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , sslTypeLabel = Messages.Data.SSLType.gb
    , connectionNamePlaceholder = "Connection name, e.g. 'gmail.com'"
    , connectionNameInfo = "The connection name must not contain whitespace or special characters."
    , imapHost = "IMAP Host"
    , imapHostPlaceholder = "IMAP host name, e.g. 'mail.gmail.com'"
    , imapPort = "IMAP Port"
    , imapUser = "IMAP User"
    , imapUserPlaceholder = "IMAP Username, e.g. 'your.name@gmail.com'"
    , imapPassword = "IMAP Password"
    , imapPasswordPlaceholder = "Password"
    , ssl = "SSL"
    , ignoreCertCheck = "Ignore certificate check"
    , enableOAuth2 = "Enable OAuth2 authentication"
    , oauth2Info = "Enabling this, allows to connect via XOAuth using the password as access token."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , sslTypeLabel = Messages.Data.SSLType.de
    , connectionNamePlaceholder = "Name der Verbindung, z.B. 'gmail.com'"
    , connectionNameInfo = "Der Name muss eine gültige ID sein, es dürfen keine Leer- oder Sonderzeichen verwendet werden."
    , imapHost = "IMAP-Server"
    , imapHostPlaceholder = "IMAP-Servername, z.B. 'mail.gmail.com'"
    , imapPort = "IMAP-Port"
    , imapUser = "IMAP-Benutzer"
    , imapUserPlaceholder = "IMAP-Benutzername, z.B. 'your.name@gmail.com'"
    , imapPassword = "IMAP-Passwort"
    , imapPasswordPlaceholder = "Passwort"
    , ssl = "SSL"
    , ignoreCertCheck = "Zertifikatprüfung ignorieren"
    , enableOAuth2 = "Aktiviere OAuth2-Authentifizierung"
    , oauth2Info = "Wenn dies aktiviert ist, wird via XOAuth authentifiziert wobei das Passwort als Access-Token verwendet wird."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , sslTypeLabel = Messages.Data.SSLType.fr
    , connectionNamePlaceholder = "Nom de la connexion ex: gmail.com"
    , connectionNameInfo = "Le nom de la connexion ne doit contenir i espace ni caractères spéciaux"
    , imapHost = "Hôte IMAP"
    , imapHostPlaceholder = "Nom de l'hôte IMAP ex: 'mail.gmail.com'"
    , imapPort = "Port IMAP"
    , imapUser = "Utilisateur IMAP"
    , imapUserPlaceholder = "Identifiant IMAP, ex: 'your.name@gmail.com'"
    , imapPassword = "Mot de passe IMAP"
    , imapPasswordPlaceholder = "Mot de passe"
    , ssl = "SSL"
    , ignoreCertCheck = "Ignorer la vérification des certificats"
    , enableOAuth2 = "Activer l'authentification OAuth2"
    , oauth2Info = "Ceci permet la connexion via XOAuth en utilisant le mot de passe comme token d'accès"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , sslTypeLabel = Messages.Data.SSLType.ja
    , connectionNamePlaceholder = "接続名（例: 'gmail.com'）"
    , connectionNameInfo = "接続名には空白や特殊文字を含めないでください。"
    , imapHost = "IMAPホスト"
    , imapHostPlaceholder = "IMAPホスト名（例: 'mail.gmail.com'）"
    , imapPort = "IMAPポート"
    , imapUser = "IMAPユーザー"
    , imapUserPlaceholder = "IMAPユーザー名（例: 'your.name@gmail.com'）"
    , imapPassword = "IMAPパスワード"
    , imapPasswordPlaceholder = "パスワード"
    , ssl = "SSL"
    , ignoreCertCheck = "証明書チェックを無視する"
    , enableOAuth2 = "OAuth2認証を有効にする"
    , oauth2Info = "これを有効にすると、パスワードをアクセストークンとして使用してXOAuth経由で接続できるようになります。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , sslTypeLabel = Messages.Data.SSLType.pt
    , connectionNamePlaceholder = "Nome da conexão, ex.: 'gmail.com'"
    , connectionNameInfo = "O nome da conexão não pode conter espaços em branco nem caracteres especiais."
    , imapHost = "Host IMAP"
    , imapHostPlaceholder = "Nome do host IMAP, ex.: 'mail.gmail.com'"
    , imapPort = "Porta IMAP"
    , imapUser = "Usuário IMAP"
    , imapUserPlaceholder = "Nome de usuário IMAP, ex.: 'seu.nome@gmail.com'"
    , imapPassword = "Senha IMAP"
    , imapPasswordPlaceholder = "Senha"
    , ssl = "SSL"
    , ignoreCertCheck = "Ignorar verificação de certificado"
    , enableOAuth2 = "Habilitar autenticação OAuth2"
    , oauth2Info = "Ativar esta opção permite conectar via XOAuth usando a senha como token de acesso."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , sslTypeLabel = Messages.Data.SSLType.zh
    , connectionNamePlaceholder = "連線名稱，例如 'gmail.com'"
    , connectionNameInfo = "連線名稱不得包含空白或特殊字元。"
    , imapHost = "IMAP 主機"
    , imapHostPlaceholder = "IMAP 主機名稱，例如 'mail.gmail.com'"
    , imapPort = "IMAP 連接埠"
    , imapUser = "IMAP 使用者"
    , imapUserPlaceholder = "IMAP 使用者名稱，例如 'your.name@gmail.com'"
    , imapPassword = "IMAP 密碼"
    , imapPasswordPlaceholder = "密碼"
    , ssl = "SSL"
    , ignoreCertCheck = "忽略憑證檢查"
    , enableOAuth2 = "啟用 OAuth2 驗證"
    , oauth2Info = "啟用後，可透過 XOAuth 連線，並以密碼作為存取權杖。"
    }
