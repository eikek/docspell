{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.PublishItems exposing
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
import Messages.Comp.ShareView
import Messages.DateFormat
import Messages.UiLanguage


type alias Texts =
    { basics : Messages.Basics.Texts
    , httpError : Http.Error -> String
    , shareForm : Messages.Comp.ShareForm.Texts
    , shareView : Messages.Comp.ShareView.Texts
    , shareMail : Messages.Comp.ShareMail.Texts
    , title : String
    , infoText : String
    , formatDateLong : Int -> String
    , formatDateShort : Int -> String
    , submitPublish : String
    , cancelPublish : String
    , submitPublishTitle : String
    , cancelPublishTitle : String
    , publishSuccessful : String
    , publishInProcess : String
    , correctFormErrors : String
    , doneLabel : String
    , sendViaMail : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , httpError = Messages.Comp.HttpError.gb
    , shareForm = Messages.Comp.ShareForm.gb
    , shareView = Messages.Comp.ShareView.gb tz
    , shareMail = Messages.Comp.ShareMail.gb
    , title = "Publish Items"
    , infoText = "Publishing items creates a cryptic link, which can be used by everyone to see the selected documents. This link cannot be guessed, but is public! It exists for a certain amount of time and can be further protected using a password."
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.English tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.English tz
    , submitPublish = "Publish"
    , submitPublishTitle = "Publish the documents now"
    , cancelPublish = "Cancel"
    , cancelPublishTitle = "Back to select view"
    , publishSuccessful = "Items published successfully"
    , publishInProcess = "Items are published …"
    , correctFormErrors = "Please correct the errors in the form."
    , doneLabel = "Done"
    , sendViaMail = "Send via E-Mail"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , httpError = Messages.Comp.HttpError.de
    , shareForm = Messages.Comp.ShareForm.de
    , shareView = Messages.Comp.ShareView.de tz
    , shareMail = Messages.Comp.ShareMail.de
    , title = "Dokumente publizieren"
    , infoText = "Beim Publizieren der Dokumente wird ein kryptischer Link erzeugt, mit welchem jeder die dahinter publizierten Dokumente einsehen kann. Dieser Link kann nicht erraten werden, ist aber öffentlich. Er ist zeitlich begrenzt und kann zusätzlich mit einem Passwort geschützt werden."
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.German tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.German tz
    , submitPublish = "Publizieren"
    , submitPublishTitle = "Dokumente jetzt publizieren"
    , cancelPublish = "Abbrechen"
    , cancelPublishTitle = "Zurück zur Auswahl"
    , publishSuccessful = "Die Dokumente wurden erfolgreich publiziert."
    , publishInProcess = "Dokumente werden publiziert…"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    , doneLabel = "Fertig"
    , sendViaMail = "Per E-Mail versenden"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , httpError = Messages.Comp.HttpError.fr
    , shareForm = Messages.Comp.ShareForm.fr
    , shareView = Messages.Comp.ShareView.fr tz
    , shareMail = Messages.Comp.ShareMail.fr
    , title = "Publier les documents"
    , infoText = "La publication de documents crée un lien aléatoire, qui peut être utilisé par n'importe qui pour voir les documents. Ce lien ne peut  être deviné mais est public ! Il existe pour un certain temps et peut en plus être protégé par un mot de passe"
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.French tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.French tz
    , submitPublish = "Publier"
    , submitPublishTitle = "Publier les documents"
    , cancelPublish = "Annuler"
    , cancelPublishTitle = "Annuler la publication"
    , publishSuccessful = "Documents publiés avec succès"
    , publishInProcess = "Documents en cous de publication ..."
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire"
    , doneLabel = "Terminé"
    , sendViaMail = "Envoyer par mail"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , httpError = Messages.Comp.HttpError.ja
    , shareForm = Messages.Comp.ShareForm.ja
    , shareView = Messages.Comp.ShareView.ja tz
    , shareMail = Messages.Comp.ShareMail.ja
    , title = "アイテムを公開"
    , infoText = "アイテムを公開すると、誰でも選択したドキュメントを閲覧できる専用のリンクが作成されます。このリンクは推測することはできませんが、公開情報です！一定期間のみ有効で、パスワードによる保護も可能です。"
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.Japanese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Japanese tz
    , submitPublish = "公開"
    , submitPublishTitle = "今すぐドキュメントを公開"
    , cancelPublish = "キャンセル"
    , cancelPublishTitle = "ビュー選択に戻る"
    , publishSuccessful = "アイテムを正常に公開しました"
    , publishInProcess = "アイテムを公開中 …"
    , correctFormErrors = "フォームの誤りを修正してください。"
    , doneLabel = "完了"
    , sendViaMail = "E-Mailで送信"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , httpError = Messages.Comp.HttpError.pt
    , shareForm = Messages.Comp.ShareForm.pt
    , shareView = Messages.Comp.ShareView.pt tz
    , shareMail = Messages.Comp.ShareMail.pt
    , title = "Publicar Itens"
    , infoText = "Publicar itens cria um link codificado, que pode ser usado por qualquer pessoa para ver os documentos selecionados. Este link não pode ser adivinhado, mas é público! Ele existe por um determinado período e pode ser protegido adicionalmente com uma senha."
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.Portuguese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Portuguese tz
    , submitPublish = "Publicar"
    , submitPublishTitle = "Publicar os documentos agora"
    , cancelPublish = "Cancelar"
    , cancelPublishTitle = "Voltar para a visualização de seleção"
    , publishSuccessful = "Itens publicados com sucesso"
    , publishInProcess = "Os itens estão sendo publicados…"
    , correctFormErrors = "Corrija os erros no formulário."
    , doneLabel = "Concluir"
    , sendViaMail = "Enviar por E-mail"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , httpError = Messages.Comp.HttpError.zh
    , shareForm = Messages.Comp.ShareForm.zh
    , shareView = Messages.Comp.ShareView.zh tz
    , shareMail = Messages.Comp.ShareMail.zh
    , title = "發布文件"
    , infoText = "發布文件會建立一個難以猜測的連結，任何人都可透過它檢視所選文件。此連結無法被猜出，但屬於公開連結！它會在一段時間內有效，也可再以密碼保護。"
    , formatDateLong = Messages.DateFormat.formatDateLong Messages.UiLanguage.Chinese tz
    , formatDateShort = Messages.DateFormat.formatDateShort Messages.UiLanguage.Chinese tz
    , submitPublish = "發布"
    , submitPublishTitle = "立即發布文件"
    , cancelPublish = "取消"
    , cancelPublishTitle = "返回選取檢視"
    , publishSuccessful = "文件發布成功"
    , publishInProcess = "正在發布文件 …"
    , correctFormErrors = "請修正表單中的錯誤。"
    , doneLabel = "完成"
    , sendViaMail = "透過電子郵件傳送"
    }
