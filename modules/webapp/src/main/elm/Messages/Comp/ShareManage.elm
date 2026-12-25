{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ShareManage exposing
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
import Messages.Basics
import Messages.Comp.HttpError
import Messages.Comp.ShareForm
import Messages.Comp.ShareMail
import Messages.Comp.ShareTable
import Messages.Comp.ShareView


type alias Texts =
    { basics : Messages.Basics.Texts
    , shareTable : Messages.Comp.ShareTable.Texts
    , shareForm : Messages.Comp.ShareForm.Texts
    , shareView : Messages.Comp.ShareView.Texts
    , shareMail : Messages.Comp.ShareMail.Texts
    , httpError : Http.Error -> String
    , newShare : String
    , copyToClipboard : String
    , openInNewTab : String
    , publicUrl : String
    , reallyDeleteShare : String
    , createNewShare : String
    , deleteThisShare : String
    , errorGeneratingQR : String
    , correctFormErrors : String
    , noName : String
    , shareInformation : String
    , sendViaMail : String
    , notOwnerInfo : String
    , showOwningSharesOnly : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , shareTable = Messages.Comp.ShareTable.gb tz
    , shareForm = Messages.Comp.ShareForm.gb
    , shareView = Messages.Comp.ShareView.gb tz
    , shareMail = Messages.Comp.ShareMail.gb
    , newShare = "New share"
    , copyToClipboard = "Copy to clipboard"
    , openInNewTab = "Open in new tab/window"
    , publicUrl = "Public URL"
    , reallyDeleteShare = "Really delete this share?"
    , createNewShare = "Create new share"
    , deleteThisShare = "Delete this share"
    , errorGeneratingQR = "Error generating QR Code"
    , correctFormErrors = "Please correct the errors in the form."
    , noName = "No Name"
    , shareInformation = "Share Information"
    , sendViaMail = "Send via E-Mail"
    , notOwnerInfo = "Only the user who created this share can edit its properties."
    , showOwningSharesOnly = "Show my shares only"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , shareTable = Messages.Comp.ShareTable.de tz
    , shareForm = Messages.Comp.ShareForm.de
    , shareView = Messages.Comp.ShareView.de tz
    , httpError = Messages.Comp.HttpError.de
    , shareMail = Messages.Comp.ShareMail.de
    , newShare = "Neue Freigabe"
    , copyToClipboard = "In die Zwischenablage kopieren"
    , openInNewTab = "Im neuen Tab/Fenster öffnen"
    , publicUrl = "Öffentliche URL"
    , reallyDeleteShare = "Diese Freigabe wirklich entfernen?"
    , createNewShare = "Neue Freigabe erstellen"
    , deleteThisShare = "Freigabe löschen"
    , errorGeneratingQR = "Fehler beim Generieren des QR-Code"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    , noName = "Ohne Name"
    , shareInformation = "Informationen zur Freigabe"
    , sendViaMail = "Per E-Mail versenden"
    , notOwnerInfo = "Nur der Benutzer, der diese Freigabe erstellt hat, kann diese auch ändern."
    , showOwningSharesOnly = "Nur meine Freigaben anzeigen"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , shareTable = Messages.Comp.ShareTable.fr tz
    , shareForm = Messages.Comp.ShareForm.fr
    , shareView = Messages.Comp.ShareView.fr tz
    , shareMail = Messages.Comp.ShareMail.fr
    , newShare = "Nouveau partage"
    , copyToClipboard = "Copier dans le presse-papier"
    , openInNewTab = "Ouvrir dans un nouvel onglet/fenêtre"
    , publicUrl = "URL publique"
    , reallyDeleteShare = "Confirmer la suppression de ce partage ?"
    , createNewShare = "Créer un nouveau partage"
    , deleteThisShare = "Supprimer un partage"
    , errorGeneratingQR = "Erreur  lors de la génération du QR Code"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire."
    , noName = "Sans nom"
    , shareInformation = "Partager des informations"
    , sendViaMail = "Envoyer par E-Mail"
    , notOwnerInfo = "Seul l'utilisateur ayant créé ce partage peut modifier ses propiétés."
    , showOwningSharesOnly = "Montrer seulement mes partages"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , shareTable = Messages.Comp.ShareTable.ja tz
    , shareForm = Messages.Comp.ShareForm.ja
    , shareView = Messages.Comp.ShareView.ja tz
    , shareMail = Messages.Comp.ShareMail.ja
    , newShare = "新しい共有"
    , copyToClipboard = "クリップボードにコピー"
    , openInNewTab = "新しいタブ/ウィンドウで開く"
    , publicUrl = "公開URL"
    , reallyDeleteShare = "この共有を本当に削除しますか？"
    , createNewShare = "新しい共有を作成"
    , deleteThisShare = "この共有を削除"
    , errorGeneratingQR = "QR Codeの生成エラー"
    , correctFormErrors = "フォームの誤りを修正してください。"
    , noName = "名前なし"
    , shareInformation = "共有情報"
    , sendViaMail = "E-Mailで送信"
    , notOwnerInfo = "この共有を作成したユーザーのみが、そのプロパティを編集できます。"
    , showOwningSharesOnly = "自分の共有のみを表示"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , shareTable = Messages.Comp.ShareTable.pt tz
    , shareForm = Messages.Comp.ShareForm.pt
    , shareView = Messages.Comp.ShareView.pt tz
    , shareMail = Messages.Comp.ShareMail.pt
    , newShare = "Novo compartilhamento"
    , copyToClipboard = "Copiar para a área de transferência"
    , openInNewTab = "Abrir em nova aba/janela"
    , publicUrl = "URL pública"
    , reallyDeleteShare = "Deseja realmente excluir este compartilhamento?"
    , createNewShare = "Criar novo compartilhamento"
    , deleteThisShare = "Excluir este compartilhamento"
    , errorGeneratingQR = "Erro ao gerar código QR"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    , noName = "Sem nome"
    , shareInformation = "Informações do compartilhamento"
    , sendViaMail = "Enviar por e-mail"
    , notOwnerInfo = "Apenas o usuário que criou este compartilhamento pode editar suas propriedades."
    , showOwningSharesOnly = "Mostrar apenas meus compartilhamentos"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , shareTable = Messages.Comp.ShareTable.zh tz
    , shareForm = Messages.Comp.ShareForm.zh
    , shareView = Messages.Comp.ShareView.zh tz
    , shareMail = Messages.Comp.ShareMail.zh
    , newShare = "新增分享"
    , copyToClipboard = "複製到剪貼簿"
    , openInNewTab = "在新分頁／視窗開啟"
    , publicUrl = "公開 URL"
    , reallyDeleteShare = "確定要刪除此分享嗎？"
    , createNewShare = "建立新分享"
    , deleteThisShare = "刪除此分享"
    , errorGeneratingQR = "產生 QR Code 時發生錯誤"
    , correctFormErrors = "請修正表單中的錯誤。"
    , noName = "無名稱"
    , shareInformation = "分享資訊"
    , sendViaMail = "透過電子郵件傳送"
    , notOwnerInfo = "僅建立此分享的使用者可編輯其屬性。"
    , showOwningSharesOnly = "僅顯示我的分享"
    }
