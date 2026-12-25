{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ShareView exposing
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
import Messages.DateFormat as DF
import Messages.UiLanguage


type alias Texts =
    { basics : Messages.Basics.Texts
    , date : Int -> String
    , qrCodeError : String
    , expiredInfo : String
    , disabledInfo : String
    , noName : String
    , copyToClipboard : String
    , openInNewTab : String
    , publishUntil : String
    , passwordProtected : String
    , views : String
    , lastAccess : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , date = DF.formatDateLong Messages.UiLanguage.English tz
    , qrCodeError = "Error generating QR Code."
    , expiredInfo = "This share has expired."
    , disabledInfo = "This share is disabled."
    , noName = "No Name"
    , copyToClipboard = "Copy to clipboard"
    , openInNewTab = "Open in new tab/window"
    , publishUntil = "Published Until"
    , passwordProtected = "Password protected"
    , views = "Views"
    , lastAccess = "Last Access"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , date = DF.formatDateLong Messages.UiLanguage.German tz
    , qrCodeError = "Fehler beim Erzeugen des QR-Codes."
    , expiredInfo = "Diese Freigabe ist abgelaufen."
    , disabledInfo = "Diese Freigae ist nicht aktiv."
    , noName = "Ohne Name"
    , copyToClipboard = "In die Zwischenablage kopieren"
    , openInNewTab = "Im neuen Tab/Fenster öffnen"
    , publishUntil = "Publiziert bis"
    , passwordProtected = "Passwordgeschützt"
    , views = "Aufrufe"
    , lastAccess = "Letzter Zugriff"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , date = DF.formatDateLong Messages.UiLanguage.French tz
    , qrCodeError = "Erreur  lors de la génération du QR Code"
    , expiredInfo = "Ce partage a expiré."
    , disabledInfo = "Ce partage est inactif."
    , noName = "Sans nom"
    , copyToClipboard = "Copier dans le presse-papier"
    , openInNewTab = "Ouvrir dans un nouvel onglet/fenêtre"
    , publishUntil = "Publié jusqu'au"
    , passwordProtected = "Protégé par mot de passe"
    , views = "Vues"
    , lastAccess = "Dernier accès"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , date = DF.formatDateLong Messages.UiLanguage.Japanese tz
    , qrCodeError = "QR Codeの生成中にエラーが発生しました。"
    , expiredInfo = "この共有リンクの期限が切れています。"
    , disabledInfo = "この共有リンクは無効です。"
    , noName = "名前なし"
    , copyToClipboard = "クリップボードにコピー"
    , openInNewTab = "新しいタブ/ウィンドウで開く"
    , publishUntil = "公開期限"
    , passwordProtected = "パスワード保護あり"
    , views = "ビュー"
    , lastAccess = "最終アクセス"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , date = DF.formatDateLong Messages.UiLanguage.Portuguese tz
    , qrCodeError = "Erro ao gerar o código QR."
    , expiredInfo = "Este compartilhamento expirou."
    , disabledInfo = "Este compartilhamento está desativado."
    , noName = "Sem nome"
    , copyToClipboard = "Copiar para a área de transferência"
    , openInNewTab = "Abrir em nova aba/janela"
    , publishUntil = "Publicado até"
    , passwordProtected = "Protegido por senha"
    , views = "Visualizações"
    , lastAccess = "Último acesso"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , date = DF.formatDateLong Messages.UiLanguage.Chinese tz
    , qrCodeError = "產生 QR Code 時發生錯誤。"
    , expiredInfo = "此分享已過期。"
    , disabledInfo = "此分享已停用。"
    , noName = "無名稱"
    , copyToClipboard = "複製到剪貼簿"
    , openInNewTab = "在新分頁／視窗開啟"
    , publishUntil = "發布至"
    , passwordProtected = "受密碼保護"
    , views = "檢視次數"
    , lastAccess = "最後存取"
    }
