{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemDetail exposing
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
import Messages.Comp.DetailEdit
import Messages.Comp.HttpError
import Messages.Comp.ItemDetail.AddFilesForm
import Messages.Comp.ItemDetail.ConfirmModal
import Messages.Comp.ItemDetail.ItemInfoHeader
import Messages.Comp.ItemDetail.Notes
import Messages.Comp.ItemDetail.RunAddonForm
import Messages.Comp.ItemDetail.SingleAttachment
import Messages.Comp.ItemLinkForm
import Messages.Comp.ItemMail
import Messages.Comp.SentMails
import Messages.DateFormat as DF
import Messages.UiLanguage


type alias Texts =
    { addFilesForm : Messages.Comp.ItemDetail.AddFilesForm.Texts
    , itemInfoHeader : Messages.Comp.ItemDetail.ItemInfoHeader.Texts
    , singleAttachment : Messages.Comp.ItemDetail.SingleAttachment.Texts
    , sentMails : Messages.Comp.SentMails.Texts
    , notes : Messages.Comp.ItemDetail.Notes.Texts
    , itemMail : Messages.Comp.ItemMail.Texts
    , detailEdit : Messages.Comp.DetailEdit.Texts
    , confirmModal : Messages.Comp.ItemDetail.ConfirmModal.Texts
    , itemLinkForm : Messages.Comp.ItemLinkForm.Texts
    , runAddonForm : Messages.Comp.ItemDetail.RunAddonForm.Texts
    , httpError : Http.Error -> String
    , key : String
    , backToSearchResults : String
    , previousItem : String
    , nextItem : String
    , sendMail : String
    , addMoreFiles : String
    , confirmItemMetadata : String
    , confirm : String
    , unconfirmItemMetadata : String
    , reprocessItem : String
    , deleteThisItem : String
    , undeleteThisItem : String
    , sentEmails : String
    , sendThisItemViaEmail : String
    , itemId : String
    , createdOn : String
    , lastUpdateOn : String
    , sendingMailNow : String
    , formatDateTime : Int -> String
    , mailSendSuccessful : String
    , showQrCode : String
    , close : String
    , selectItem : String
    , deselectItem : String
    , relatedItems : String
    , runAddonLabel : String
    , runAddonTitle : String
    }


gb : TimeZone -> Texts
gb tz =
    { addFilesForm = Messages.Comp.ItemDetail.AddFilesForm.gb
    , itemInfoHeader = Messages.Comp.ItemDetail.ItemInfoHeader.gb tz
    , singleAttachment = Messages.Comp.ItemDetail.SingleAttachment.gb tz
    , sentMails = Messages.Comp.SentMails.gb tz
    , notes = Messages.Comp.ItemDetail.Notes.gb
    , itemMail = Messages.Comp.ItemMail.gb
    , detailEdit = Messages.Comp.DetailEdit.gb
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.gb
    , itemLinkForm = Messages.Comp.ItemLinkForm.gb tz
    , runAddonForm = Messages.Comp.ItemDetail.RunAddonForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , key = "Key"
    , backToSearchResults = "Back to search results"
    , previousItem = "Previous item"
    , nextItem = "Next item"
    , sendMail = "Send Mail"
    , addMoreFiles = "Add more files to this item"
    , confirmItemMetadata = "Confirm metadata"
    , confirm = "Confirm"
    , unconfirmItemMetadata = "Un-confirm item metadata"
    , reprocessItem = "Reprocess this item"
    , deleteThisItem = "Delete this item"
    , undeleteThisItem = "Restore this item"
    , sentEmails = "Sent E-Mails"
    , sendThisItemViaEmail = "Send this item via E-Mail"
    , itemId = "Item ID"
    , createdOn = "Created on"
    , lastUpdateOn = "Last update on"
    , sendingMailNow = "Sending e-mail…"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.English tz
    , mailSendSuccessful = "Mail sent."
    , showQrCode = "Show URL as QR code"
    , close = "Close"
    , selectItem = "Select this item"
    , deselectItem = "Deselect this item"
    , relatedItems = "Linked items"
    , runAddonLabel = "Run addon"
    , runAddonTitle = "Run an addon on this item"
    }


de : TimeZone -> Texts
de tz =
    { addFilesForm = Messages.Comp.ItemDetail.AddFilesForm.de
    , itemInfoHeader = Messages.Comp.ItemDetail.ItemInfoHeader.de tz
    , singleAttachment = Messages.Comp.ItemDetail.SingleAttachment.de tz
    , sentMails = Messages.Comp.SentMails.de tz
    , notes = Messages.Comp.ItemDetail.Notes.de
    , itemMail = Messages.Comp.ItemMail.de
    , detailEdit = Messages.Comp.DetailEdit.de
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.de
    , itemLinkForm = Messages.Comp.ItemLinkForm.de tz
    , runAddonForm = Messages.Comp.ItemDetail.RunAddonForm.de
    , httpError = Messages.Comp.HttpError.de
    , key = "Taste"
    , backToSearchResults = "Zurück zur Suche"
    , previousItem = "Vorheriges Dokument"
    , nextItem = "Nächstes Dokument"
    , sendMail = "E-Mail senden"
    , addMoreFiles = "Diesem Dokument weitere Dateien anfügen"
    , confirmItemMetadata = "Metadaten bestätigen"
    , confirm = "Bestätige"
    , unconfirmItemMetadata = "Widerrufe Bestätigung"
    , reprocessItem = "Das Dokument erneut verarbeiten"
    , deleteThisItem = "Das Dokument löschen"
    , undeleteThisItem = "Das Dokument wiederherstellen"
    , sentEmails = "Versendete E-Mails"
    , sendThisItemViaEmail = "Sende dieses Dokument via E-Mail"
    , itemId = "Dokument-ID"
    , createdOn = "Erstellt am"
    , lastUpdateOn = "Letzte Aktualisierung"
    , sendingMailNow = "E-Mail wird gesendet…"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.German tz
    , mailSendSuccessful = "E-Mail wurde versendet."
    , showQrCode = "Link als QR code anzeigen"
    , close = "Schließen"
    , selectItem = "Zur Auswahl hinzufügen"
    , deselectItem = "Aus Auswahl entfernen"
    , relatedItems = "Verknüpfte Dokumente"
    , runAddonLabel = "Addon ausführen"
    , runAddonTitle = "Addons für dieses Dokument ausführen"
    }


fr : TimeZone -> Texts
fr tz =
    { addFilesForm = Messages.Comp.ItemDetail.AddFilesForm.fr
    , itemInfoHeader = Messages.Comp.ItemDetail.ItemInfoHeader.fr tz
    , singleAttachment = Messages.Comp.ItemDetail.SingleAttachment.fr tz
    , sentMails = Messages.Comp.SentMails.fr tz
    , notes = Messages.Comp.ItemDetail.Notes.fr
    , itemMail = Messages.Comp.ItemMail.fr
    , detailEdit = Messages.Comp.DetailEdit.fr
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.fr
    , itemLinkForm = Messages.Comp.ItemLinkForm.fr tz
    , runAddonForm = Messages.Comp.ItemDetail.RunAddonForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , key = "Clé"
    , backToSearchResults = "Retour aux résultat de recherche"
    , previousItem = "Document précédent"
    , nextItem = "Document suivant"
    , sendMail = "Envoyer par mail"
    , addMoreFiles = "Ajouter plus de fichier à ce document"
    , confirmItemMetadata = "Valider  les metadonnées"
    , confirm = "Valider"
    , unconfirmItemMetadata = "Invalider  les metadonnées"
    , reprocessItem = "Retraiter le document"
    , deleteThisItem = "Supprimer ce document"
    , undeleteThisItem = "Restorer  ce document"
    , sentEmails = "E-Mail envoyés"
    , sendThisItemViaEmail = "Envoyer  ce document par E-Mail"
    , itemId = "Item ID"
    , createdOn = "Créé le"
    , lastUpdateOn = "Dernière mise à jour le"
    , sendingMailNow = "e-mail en cours d'envoi…"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.French tz
    , mailSendSuccessful = "Mail envoyé."
    , showQrCode = "Afficher l'URL en  QR code"
    , close = "Fermer"
    , selectItem = "Sélectionner  ce document"
    , deselectItem = "Désélectionner  ce document"
    , relatedItems = "Documents associés"
    , runAddonLabel = "Run addon"
    , runAddonTitle = "Run an addon on this item"
    }



-- TODO translate-fr


ja : TimeZone -> Texts
ja tz =
    { addFilesForm = Messages.Comp.ItemDetail.AddFilesForm.ja
    , itemInfoHeader = Messages.Comp.ItemDetail.ItemInfoHeader.ja tz
    , singleAttachment = Messages.Comp.ItemDetail.SingleAttachment.ja tz
    , sentMails = Messages.Comp.SentMails.ja tz
    , notes = Messages.Comp.ItemDetail.Notes.ja
    , itemMail = Messages.Comp.ItemMail.ja
    , detailEdit = Messages.Comp.DetailEdit.ja
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.ja
    , itemLinkForm = Messages.Comp.ItemLinkForm.ja tz
    , runAddonForm = Messages.Comp.ItemDetail.RunAddonForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , key = "キー"
    , backToSearchResults = "検索結果に戻る"
    , previousItem = "前のアイテム"
    , nextItem = "次のアイテム"
    , sendMail = "メールを送信"
    , addMoreFiles = "このアイテムにさらにファイルを追加"
    , confirmItemMetadata = "メタデータの確認"
    , confirm = "確認"
    , unconfirmItemMetadata = "アイテムのメタデータを未確認にする"
    , reprocessItem = "このアイテムを再処理する"
    , deleteThisItem = "このアイテムを削除"
    , undeleteThisItem = "このアイテムを復元する"
    , sentEmails = "送信済みE-Mail"
    , sendThisItemViaEmail = "この項目をE-Mailで送信"
    , itemId = "アイテムID"
    , createdOn = "作成日"
    , lastUpdateOn = "最終更新日:"
    , sendingMailNow = "E-Mailを送信中…"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Japanese tz
    , mailSendSuccessful = "メールを送信しました。"
    , showQrCode = "URLをQRコードで表示"
    , close = "閉じる"
    , selectItem = "この項目を選択"
    , deselectItem = "このアイテムの選択を解除"
    , relatedItems = "リンク済みアイテム"
    , runAddonLabel = "アドオンを実行"
    , runAddonTitle = "このアイテムにアドオンを実行"
    }


pt : TimeZone -> Texts
pt tz =
    { addFilesForm = Messages.Comp.ItemDetail.AddFilesForm.pt
    , itemInfoHeader = Messages.Comp.ItemDetail.ItemInfoHeader.pt tz
    , singleAttachment = Messages.Comp.ItemDetail.SingleAttachment.pt tz
    , sentMails = Messages.Comp.SentMails.pt tz
    , notes = Messages.Comp.ItemDetail.Notes.pt
    , itemMail = Messages.Comp.ItemMail.pt
    , detailEdit = Messages.Comp.DetailEdit.pt
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.pt
    , itemLinkForm = Messages.Comp.ItemLinkForm.pt tz
    , runAddonForm = Messages.Comp.ItemDetail.RunAddonForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , key = "Chave"
    , backToSearchResults = "Voltar aos resultados da busca"
    , previousItem = "Item anterior"
    , nextItem = "Próximo item"
    , sendMail = "Enviar e-mail"
    , addMoreFiles = "Adicionar mais arquivos a este item"
    , confirmItemMetadata = "Confirmar metadados"
    , confirm = "Confirmar"
    , unconfirmItemMetadata = "Desfazer confirmação dos metadados do item"
    , reprocessItem = "Reprocessar este item"
    , deleteThisItem = "Excluir este item"
    , undeleteThisItem = "Restaurar este item"
    , sentEmails = "E-mails enviados"
    , sendThisItemViaEmail = "Enviar este item por e-mail"
    , itemId = "ID do item"
    , createdOn = "Criado em"
    , lastUpdateOn = "Última atualização em"
    , sendingMailNow = "Enviando e-mail…"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Portuguese tz
    , mailSendSuccessful = "E-mail enviado."
    , showQrCode = "Exibir URL como código QR"
    , close = "Fechar"
    , selectItem = "Selecionar este item"
    , deselectItem = "Desmarcar este item"
    , relatedItems = "Itens vinculados"
    , runAddonLabel = "Executar complemento"
    , runAddonTitle = "Executar um complemento neste item"
    }


zh : TimeZone -> Texts
zh tz =
    { addFilesForm = Messages.Comp.ItemDetail.AddFilesForm.zh
    , itemInfoHeader = Messages.Comp.ItemDetail.ItemInfoHeader.zh tz
    , singleAttachment = Messages.Comp.ItemDetail.SingleAttachment.zh tz
    , sentMails = Messages.Comp.SentMails.zh tz
    , notes = Messages.Comp.ItemDetail.Notes.zh
    , itemMail = Messages.Comp.ItemMail.zh
    , detailEdit = Messages.Comp.DetailEdit.zh
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.zh
    , itemLinkForm = Messages.Comp.ItemLinkForm.zh tz
    , runAddonForm = Messages.Comp.ItemDetail.RunAddonForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , key = "金鑰"
    , backToSearchResults = "返回搜尋結果"
    , previousItem = "上一份文件"
    , nextItem = "下一份文件"
    , sendMail = "傳送郵件"
    , addMoreFiles = "為此文件新增更多檔案"
    , confirmItemMetadata = "確認中繼資料"
    , confirm = "確認"
    , unconfirmItemMetadata = "取消確認文件中繼資料"
    , reprocessItem = "重新處理此文件"
    , deleteThisItem = "刪除此文件"
    , undeleteThisItem = "還原此文件"
    , sentEmails = "已寄出的電子郵件"
    , sendThisItemViaEmail = "透過電子郵件傳送此文件"
    , itemId = "文件 ID"
    , createdOn = "建立於"
    , lastUpdateOn = "最後更新於"
    , sendingMailNow = "正在傳送電子郵件…"
    , formatDateTime = DF.formatDateTimeLong Messages.UiLanguage.Chinese tz
    , mailSendSuccessful = "郵件已寄出。"
    , showQrCode = "以 QR Code 顯示 URL"
    , close = "關閉"
    , selectItem = "選取此文件"
    , deselectItem = "取消選取此文件"
    , relatedItems = "已連結的文件"
    , runAddonLabel = "執行附加元件"
    , runAddonTitle = "在此文件上執行附加元件"
    }
