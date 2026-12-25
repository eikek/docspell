{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.OtpSetup exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Comp.HttpError
import Messages.DateFormat
import Messages.UiLanguage


type alias Texts =
    { httpError : Http.Error -> String
    , formatDateShort : Int -> String
    , errorTitle : String
    , stateErrorInfoText : String
    , errorGeneratingQR : String
    , initErrorInfo : String
    , confirmErrorInfo : String
    , disableErrorInfo : String
    , twoFaActiveSince : String
    , revert2FAText : String
    , disableButton : String
    , disableConfirmBoxInfo : String
    , setupTwoFactorAuth : String
    , setupTwoFactorAuthInfo : String
    , activateButton : String
    , setupConfirmLabel : String
    , scanQRCode : String
    , codeInvalid : String
    , ifNotQRCode : String
    , reloadToTryAgain : String
    , twoFactorNowActive : String
    , revertInfo : String
    }


gb : TimeZone -> Texts
gb tz =
    { httpError = Messages.Comp.HttpError.gb
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.English tz
    , errorTitle = "Error"
    , stateErrorInfoText = "There was a problem determining the current state of your two factor authentication scheme:"
    , errorGeneratingQR = "Error generating QR Code"
    , initErrorInfo = "There was an error when initializing two-factor authentication."
    , confirmErrorInfo = "There was an error when confirming the setup!"
    , disableErrorInfo = "There was an error when disabling 2FA!"
    , twoFaActiveSince = "Two Factor Authentication is active since "
    , revert2FAText = "If you really want to revert back to password-only authentication, you can do this here. You can run the setup any time to enable the second factor again."
    , disableButton = "Disable 2FA"
    , disableConfirmBoxInfo = "Enter a TOTP code and click the button to disable 2FA."
    , setupTwoFactorAuth = "Setup Two Factor Authentication"
    , setupTwoFactorAuthInfo = "You can setup a second factor for authentication using a one-time password. When clicking the button a secret is generated that you can load into an app on your mobile device. The app then provides a 6 digit code that you need to pass in the field in order to confirm and finalize the setup."
    , activateButton = "Activate two-factor authentication"
    , setupConfirmLabel = "Confirm"
    , scanQRCode = "Scan this QR code with your device and enter the 6 digit code:"
    , codeInvalid = "The code was invalid!"
    , ifNotQRCode = "If you cannot use the qr code, enter this secret:"
    , reloadToTryAgain = "If you want to try again, reload the page."
    , twoFactorNowActive = "Two Factor Authentication is now active!"
    , revertInfo = "You can revert back to password-only auth any time (reload this page)."
    }


de : TimeZone -> Texts
de tz =
    { httpError = Messages.Comp.HttpError.de
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.German tz
    , errorTitle = "Fehler"
    , stateErrorInfoText = "Es gab ein Problem, den Status der Zwei-Faktor-Authentifizierung zu ermittlen:"
    , errorGeneratingQR = "Fehler beim Generieren des QR-Code"
    , initErrorInfo = "Es gab ein Problem beim Initialisieren der Zwei-Faktor-Authentifizierung."
    , confirmErrorInfo = "Es gab ein Problem bei der Verifizierung!"
    , disableErrorInfo = "Es gab ein Problem die Zwei-Faktor-Authentifizierung zu entfernen."
    , twoFaActiveSince = "Die Zwei-Faktor-Authentifizierung ist aktiv seit "
    , revert2FAText = "Die Zwei-Faktor-Authentifizierung kann hier wieder deaktiviert werden. Danach kann die Einrichtung wieder von neuem gestartet werden, um 2FA wieder zu aktivieren."
    , disableButton = "Deaktiviere 2FA"
    , disableConfirmBoxInfo = "Tippe `OK` in das Feld und klicke, um die Zwei-Faktor-Authentifizierung zu deaktivieren."
    , setupTwoFactorAuth = "Zwei-Faktor-Authentifizierung einrichten"
    , setupTwoFactorAuthInfo = "Ein zweiter Faktor zur Authentifizierung mittels eines Einmalkennworts kann eingerichtet werden. Beim Klicken des Button wird ein Schlüssel generiert, der an eine Authentifizierungs-App eines mobilen Gerätes übetragen werden kann. Danach präsentiert die App ein 6-stelliges Kennwort, welches zur Bestätigung und zum Abschluss angegeben werden muss."
    , activateButton = "Zwei-Faktor-Authentifizierung aktivieren"
    , setupConfirmLabel = "Bestätigung"
    , scanQRCode = "Scanne den QR Code mit der Authentifizierungs-App und gebe den 6-stelligen Code ein:"
    , codeInvalid = "Der Code war ungültig!"
    , ifNotQRCode = "Wenn der QR-Code nicht möglich ist, kann der Schlüssel manuell eingegeben werden:"
    , reloadToTryAgain = "Um es noch einmal zu versuchen, bitte die Seite neu laden."
    , twoFactorNowActive = "Die Zwei-Faktor-Authentifizierung ist nun aktiv!"
    , revertInfo = "Es kann jederzeit zur normalen Passwort-Authentifizierung zurück gegangen werden (dazu Seite neu laden)."
    }


fr : TimeZone -> Texts
fr tz =
    { httpError = Messages.Comp.HttpError.fr
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.French tz
    , errorTitle = "Erreur"
    , stateErrorInfoText = "Erreur pour déterminer l'état actuel de votre schéma d'authentification à  deux facteurs"
    , errorGeneratingQR = "Erreur lors de la génération du QR code"
    , initErrorInfo = "Erreur lors de l'initialisation  de l'authentification deux facteurs."
    , confirmErrorInfo = "Erreur lors de la confirmation de la configuration."
    , disableErrorInfo = "Erreur pour désactiver l'A2F"
    , twoFaActiveSince = "Authentification deux facteurs active depuis "
    , revert2FAText = "Si vous souhaitez revenir à l'authentification par mot de passe seul, vous pouvez le faire ici. Il sera possible de réactiver le deuxième facteur plus tard."
    , disableButton = "Désactiver A2F"
    , disableConfirmBoxInfo = "Entre un code TOTP et cliquer sur le bouton pour désactiver A2F"
    , setupTwoFactorAuth = "Paramétrer l'authentification 2 facteurs (A2F)"
    , setupTwoFactorAuthInfo =
        "Il est possible d'ajouter un deuxième facteur en utilisant un mot de passe à usage unique. "
            ++ "En cliquant sur le bouton, un nouveau de mot de passe est généré permettant de se connecter via l'application mobile. "
            ++ "L'application fournira un code à 6 chiffres qu'il faudra reporter dans le champs pour confirmer et finaliser la configuration"
    , activateButton = "Activer l'authentification 2 facteurs"
    , setupConfirmLabel = "Confirmer"
    , scanQRCode = "Scanner le QR code avec votre appareil et entrer le code à 6 chiffres."
    , codeInvalid = "Le code est invalide !"
    , ifNotQRCode = " Si vous ne pouvez pas utiliser le QR code, entrer le mot de passe à usage unique:"
    , reloadToTryAgain = "Pour recommencer, merci de recharger la page."
    , twoFactorNowActive = "L'authentification deux facteurs est désormais active !"
    , revertInfo = "Il est possible de revenir à l'authentification par mot de passe seul à tout moment (recharger la page)."
    }


ja : TimeZone -> Texts
ja tz =
    { httpError = Messages.Comp.HttpError.ja
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Japanese tz
    , errorTitle = "エラー"
    , stateErrorInfoText = "2要素認証スキームの現在の状態を特定できませんでした:"
    , errorGeneratingQR = "QR Codeの生成エラー"
    , initErrorInfo = "二要素認証の初期化中にエラーが発生しました。"
    , confirmErrorInfo = "セットアップの確認中にエラーが発生しました！"
    , disableErrorInfo = "2FAの無効化中にエラーが発生しました！"
    , twoFaActiveSince = "2要素認証は以下から有効です： "
    , revert2FAText = "パスワード認証のみに戻したい場合は、こちらから実行できます。いつでもセットアップをやり直して、二要素認証を再度有効にすることが可能です。"
    , disableButton = "2FAを無効にする"
    , disableConfirmBoxInfo = "TOTPコードを入力し、ボタンをクリックして2FAを無効にしてください。"
    , setupTwoFactorAuth = "二要素認証を設定"
    , setupTwoFactorAuthInfo = "ワンタイムパスワードを使用した二要素認証を設定できます。ボタンをクリックするとシークレットが生成されるので、モバイルデバイスのアプリに読み込めます。その後、アプリに表示される6桁のコードを入力して設定を確定します。"
    , activateButton = "2要素認証を有効にする"
    , setupConfirmLabel = "確認"
    , scanQRCode = "デバイスでこのQRコードをスキャンし、6桁のコードを入力してください："
    , codeInvalid = "コードが無効です！"
    , ifNotQRCode = "QRコードを使用できない場合は、この秘密のコードを入力してください："
    , reloadToTryAgain = "もう一度試すには、ページを再読み込みしてください。"
    , twoFactorNowActive = "2要素認証が有効になりました！"
    , revertInfo = "いつでもパスワード認証のみに戻すことができます（このページを再読み込みしてください）。"
    }


pt : TimeZone -> Texts
pt tz =
    { httpError = Messages.Comp.HttpError.pt
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Portuguese tz
    , errorTitle = "Erro"
    , stateErrorInfoText = "Ocorreu um problema ao determinar o estado atual do seu esquema de autenticação de dois fatores:"
    , errorGeneratingQR = "Erro ao gerar o código QR"
    , initErrorInfo = "Ocorreu um erro ao inicializar a autenticação de dois fatores."
    , confirmErrorInfo = "Ocorreu um erro ao confirmar a configuração!"
    , disableErrorInfo = "Ocorreu um erro ao desativar o 2FA!"
    , twoFaActiveSince = "A autenticação de dois fatores está ativa desde "
    , revert2FAText = "Se você realmente deseja voltar para a autenticação apenas por senha, você pode fazer isso aqui. Você pode refazer a configuração a qualquer momento para ativar o segundo fator novamente."
    , disableButton = "Desativar 2FA"
    , disableConfirmBoxInfo = "Insira um código TOTP e clique no botão para desativar o 2FA."
    , setupTwoFactorAuth = "Configurar autenticação de dois fatores"
    , setupTwoFactorAuthInfo = "Você pode configurar um segundo fator de autenticação usando uma senha de uso único. Ao clicar no botão, uma chave secreta será gerada para que você possa adicioná-la a um aplicativo em seu dispositivo móvel. O aplicativo fornecerá um código de 6 dígitos que você precisa inserir no campo para confirmar e finalizar a configuração."
    , activateButton = "Ativar autenticação de dois fatores"
    , setupConfirmLabel = "Confirmar"
    , scanQRCode = "Escaneie este código QR com seu dispositivo e insira o código de 6 dígitos:"
    , codeInvalid = "O código é inválido!"
    , ifNotQRCode = "Se não for possível usar o código QR, insira esta chave secreta:"
    , reloadToTryAgain = "Se quiser tentar novamente, recarregue a página."
    , twoFactorNowActive = "A autenticação de dois fatores agora está ativa!"
    , revertInfo = "Você pode voltar para a autenticação apenas por senha a qualquer momento (recarregue esta página)."
    }


zh : TimeZone -> Texts
zh tz =
    { httpError = Messages.Comp.HttpError.zh
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Chinese tz
    , errorTitle = "錯誤"
    , stateErrorInfoText = "判斷您的雙重驗證目前狀態時發生問題："
    , errorGeneratingQR = "產生 QR Code 時發生錯誤"
    , initErrorInfo = "初始化雙重驗證時發生錯誤。"
    , confirmErrorInfo = "確認設定時發生錯誤！"
    , disableErrorInfo = "停用雙重驗證（2FA）時發生錯誤！"
    , twoFaActiveSince = "雙重驗證已啟用，自 "
    , revert2FAText = "若確定要回復為僅使用密碼驗證，可在此操作。您隨時可重新執行設定，再次啟用第二重驗證。"
    , disableButton = "停用雙重驗證（2FA）"
    , disableConfirmBoxInfo = "輸入 TOTP 代碼並點擊按鈕以停用雙重驗證（2FA）。"
    , setupTwoFactorAuth = "設定雙重驗證"
    , setupTwoFactorAuthInfo = "您可以使用一次性密碼設定第二重驗證。點擊按鈕後會產生一組密鑰，您可將它載入行動裝置上的應用程式。該應用程式會提供 6 位數代碼，您需將代碼填入欄位，以確認並完成設定。"
    , activateButton = "啟用雙重驗證"
    , setupConfirmLabel = "確認"
    , scanQRCode = "使用您的裝置掃描此 QR Code，並輸入 6 位數代碼："
    , codeInvalid = "代碼無效！"
    , ifNotQRCode = "若無法使用 QR Code，請輸入此密鑰："
    , reloadToTryAgain = "若要重試，請重新載入頁面。"
    , twoFactorNowActive = "雙重驗證現已啟用！"
    , revertInfo = "您可以隨時回復為僅使用密碼驗證（重新載入此頁面）。"
    }
