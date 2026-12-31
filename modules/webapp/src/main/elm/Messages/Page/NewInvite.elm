{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Page.NewInvite exposing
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
    , createNewInvitations : String
    , invitationKey : String
    , password : String
    , reset : String
    , newInvitationCreated : String
    , inviteInfo : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , createNewInvitations = "Create new invitations"
    , invitationKey = "Invitation Key"
    , password = "Password"
    , reset = "Reset"
    , newInvitationCreated = "New invitation created."
    , inviteInfo =
        """
Docspell requires an invite when signing up. You can
create these invites here and send them to friends so
they can signup with docspell.

Each invite can only be used once. You'll need to
create one key for each person you want to invite.

Creating an invite requires providing the password
from the configuration.
"""
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , createNewInvitations = "Neue Einladung erstellen"
    , invitationKey = "Einladungs-ID"
    , password = "Passwort"
    , reset = "Zurücksetzen"
    , newInvitationCreated = "Neue Einladung erstellt."
    , inviteInfo =
        """
Docspell erfordert eine Einladung, wenn ein neues Konto registriert
wird. Diese Einladungen können hier erstellt und dann an
Freunde/Bekannte versendet werden, damit diese sich ein Konto
erstellen können.

Jede Einladung kann genau einmal verwendet werden und läuft nach
einiger Zeit ab. Es muss also für jede Person eine neue Einladung
generiert werden.

Um eine Einladung zu erstellen, wird das Passwort aus der
Konfiguration benötigt.

"""
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , createNewInvitations = "Créer de nouvelles invitations"
    , invitationKey = "Clé d'invitation"
    , password = "Mot de passe"
    , reset = "Reset"
    , newInvitationCreated = "Nouvelle invitation créée."
    , inviteInfo =
        """
Docspell requiert une invitation pour s'inscrire. Les
invitations peuvent être créées ici et envoyées  à des
amis afin qu'ils puissent s'inscrire.

Chaque invitation peut être utilisée uniquement une
seule fois.  Chaque nouvelle personne invitée nécessitera
la création d'une nouvelle clé.

La création d'invitation requiert de fournir le mot 
de passe configuré.
"""
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , createNewInvitations = "新しい招待を作成"
    , invitationKey = "招待キー"
    , password = "パスワード"
    , reset = "リセット"
    , newInvitationCreated = "新しい招待を作成しました。"
    , inviteInfo =
        """
Docspell requires an invite when signing up. You can
create these invites here and send them to friends so
they can signup with docspell.

Each invite can only be used once. You'll need to
create one key for each person you want to invite.

Creating an invite requires providing the password
from the configuration.
"""
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , createNewInvitations = "Criar novos convites"
    , invitationKey = "Chave do convite"
    , password = "Senha"
    , reset = "Redefinir"
    , newInvitationCreated = "Novo convite criado."
    , inviteInfo =
        """O Docspell exige um convite para o cadastro. Você pode
criar esses convites aqui e enviá-los a amigos para que
eles possam se cadastrar no Docspell.

Cada convite só pode ser usado uma vez. Você precisará
criar uma chave para cada pessoa que desejar convidar.

A criação de um convite exige o fornecimento da senha
da configuração."""
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , createNewInvitations = "建立新邀請"
    , invitationKey = "邀請金鑰"
    , password = "密碼"
    , reset = "重設"
    , newInvitationCreated = "新邀請已建立。"
    , inviteInfo =
        """
註冊 Docspell 需要邀請。您可以在這裡
建立邀請，並傳送給朋友，讓他們
註冊 Docspell。

每個邀請僅能使用一次。您需要為每位
想邀請的人各建立一組金鑰。

建立邀請需要提供設定中的密碼。
"""
    }
