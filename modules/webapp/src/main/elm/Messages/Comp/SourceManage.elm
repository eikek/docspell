{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.SourceManage exposing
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
import Messages.Comp.SourceForm
import Messages.Comp.SourceTable


type alias Texts =
    { basics : Messages.Basics.Texts
    , sourceTable : Messages.Comp.SourceTable.Texts
    , sourceForm : Messages.Comp.SourceForm.Texts
    , httpError : Http.Error -> String
    , addSourceUrl : String
    , newSource : String
    , publicUploads : String
    , sourceInfoText : String
    , itemsCreatedInfo : Int -> String
    , publicUploadPage : String
    , copyToClipboard : String
    , openInNewTab : String
    , publicUploadUrl : String
    , reallyDeleteSource : String
    , createNewSource : String
    , deleteThisSource : String
    , errorGeneratingQR : String
    , correctFormErrors : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , sourceTable = Messages.Comp.SourceTable.gb
    , sourceForm = Messages.Comp.SourceForm.gb
    , httpError = Messages.Comp.HttpError.gb
    , addSourceUrl = "Add a source url"
    , newSource = "New source"
    , publicUploads = "Public Uploads"
    , sourceInfoText =
        "This source defines URLs that can be used by anyone to send files to "
            ++ "you. There is a web page that you can share or the API url can be used "
            ++ "with other clients."
    , itemsCreatedInfo =
        \n ->
            "There have been "
                ++ String.fromInt n
                ++ " items created through this source."
    , publicUploadPage = "Public Upload Page"
    , copyToClipboard = "Copy to clipboard"
    , openInNewTab = "Open in new tab/window"
    , publicUploadUrl = "Public API Upload URL"
    , reallyDeleteSource = "Really delete this source?"
    , createNewSource = "Create new source"
    , deleteThisSource = "Delete this source"
    , errorGeneratingQR = "Error generating QR Code"
    , correctFormErrors = "Please correct the errors in the form."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , sourceTable = Messages.Comp.SourceTable.de
    , sourceForm = Messages.Comp.SourceForm.de
    , httpError = Messages.Comp.HttpError.de
    , addSourceUrl = "Quell-URL hinzufügen"
    , newSource = "Neue Quelle"
    , publicUploads = "Öffentlicher Upload"
    , sourceInfoText =
        "Diese Quelle definiert eine zuällige URL, die von jedem genutzt werden kann, um Dateien ins "
            ++ "Kollektiv zu senden. Es gibt eine Webseite die Du teilen kannst oder eine API-URL, "
            ++ "die mit anderen Programmen wie der Android App, verwendet werden kann."
    , itemsCreatedInfo =
        \n ->
            "Es wurden "
                ++ String.fromInt n
                ++ " Dokumente durch diese Quelle erzeugt."
    , publicUploadPage = "Öffentliche Upload-Webseite"
    , copyToClipboard = "In die Zwischenablage kopieren"
    , openInNewTab = "Im neuen Tab/Fenster öffnen"
    , publicUploadUrl = "Öffentliche API-Upload-URL"
    , reallyDeleteSource = "Diese Quelle wirklich entfernen?"
    , createNewSource = "Neue Quelle erstellen"
    , deleteThisSource = "Quelle löschen"
    , errorGeneratingQR = "Fehler beim Generieren des QR-Code"
    , correctFormErrors = "Bitte korrigiere die Fehler im Formular."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , sourceTable = Messages.Comp.SourceTable.fr
    , sourceForm = Messages.Comp.SourceForm.fr
    , httpError = Messages.Comp.HttpError.fr
    , addSourceUrl = "Ajouter une url source"
    , newSource = "Nouvelle source"
    , publicUploads = "Envois publiques"
    , sourceInfoText =
        "Cette source défini les URL vers les lequelles n'importe qui peut vous envoyer"
            ++ "des fichiers. Il y a une page web pouvant être partagée ou l'url de l'API"
            ++ "peut être utilisée avec d'autres clients."
    , itemsCreatedInfo =
        \n ->
            ""
                ++ String.fromInt n
                ++ " documents créés via cette source."
    , publicUploadPage = "Page des envois publiques"
    , copyToClipboard = "Copier dans le presse-papier"
    , openInNewTab = "Ouvrir dans un nouvel onglet/fenêtre"
    , publicUploadUrl = "URL pour l'API publique d'envoi"
    , reallyDeleteSource = "Confirmer la suppression de cette source ?"
    , createNewSource = "Créer une nouvelle source"
    , deleteThisSource = "Supprimer cette source"
    , errorGeneratingQR = "Erreur lors de la génération du  QR Code"
    , correctFormErrors = "Veuillez corriger les erreurs du formulaire."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , sourceTable = Messages.Comp.SourceTable.ja
    , sourceForm = Messages.Comp.SourceForm.ja
    , httpError = Messages.Comp.HttpError.ja
    , addSourceUrl = "ソースURLを追加"
    , newSource = "新規ソース"
    , publicUploads = "公開アップロード"
    , sourceInfoText = "このソースは、誰でもファイルを送信するために使用できるURLを定義します： "
            ++ "you. There is a web page that you can share or the API url can be used "
            ++ "with other clients."
    , itemsCreatedInfo =
        \n ->
            "There have been "
                ++ String.fromInt n
                ++ " items created through this source."
    , publicUploadPage = "公開アップロードページ"
    , copyToClipboard = "クリップボードにコピー"
    , openInNewTab = "新しいタブ/ウィンドウで開く"
    , publicUploadUrl = "公開APIアップロードURL"
    , reallyDeleteSource = "本当にこのソースを削除しますか？"
    , createNewSource = "新規ソースを作成"
    , deleteThisSource = "このソースを削除"
    , errorGeneratingQR = "QRコードの生成エラー"
    , correctFormErrors = "フォーム内のエラーを修正してください。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , sourceTable = Messages.Comp.SourceTable.pt
    , sourceForm = Messages.Comp.SourceForm.pt
    , httpError = Messages.Comp.HttpError.pt
    , addSourceUrl = "Adicionar uma URL de fonte"
    , newSource = "Nova fonte"
    , publicUploads = "Uploads Públicos"
    , sourceInfoText =
        "Esta fonte define URLs que podem ser usadas por qualquer pessoa para "
            ++ "lhe enviar arquivos. Existe uma página web que pode ser compartilhada, "
            ++ "ou a URL da API pode ser usada com outros clientes."
    , itemsCreatedInfo =
        \n ->
            "Foram criados "
                ++ String.fromInt n
                ++ " itens por meio desta fonte."
    , publicUploadPage = "Página de Upload Público"
    , copyToClipboard = "Copiar para a área de transferência"
    , openInNewTab = "Abrir em nova aba/janela"
    , publicUploadUrl = "URL da API de Upload Público"
    , reallyDeleteSource = "Deseja realmente excluir esta fonte?"
    , createNewSource = "Criar nova fonte"
    , deleteThisSource = "Excluir esta fonte"
    , errorGeneratingQR = "Erro ao gerar QR Code"
    , correctFormErrors = "Por favor, corrija os erros no formulário."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , sourceTable = Messages.Comp.SourceTable.zh
    , sourceForm = Messages.Comp.SourceForm.zh
    , httpError = Messages.Comp.HttpError.zh
    , addSourceUrl = "新增來源 URL"
    , newSource = "新增來源"
    , publicUploads = "公開上傳"
    , sourceInfoText =
        "此來源定義任何人都可用來將檔案傳送給您的 URL。"
            ++ "您可以分享網頁，或透過 API URL 使用"
            ++ "其他用戶端。"
    , itemsCreatedInfo =
        \n ->
            "已透過此來源建立 "
                ++ String.fromInt n
                ++ " 份文件。"
    , publicUploadPage = "公開上傳頁面"
    , copyToClipboard = "複製到剪貼簿"
    , openInNewTab = "在新分頁／視窗開啟"
    , publicUploadUrl = "公開 API 上傳 URL"
    , reallyDeleteSource = "確定要刪除此來源嗎？"
    , createNewSource = "建立新來源"
    , deleteThisSource = "刪除此來源"
    , errorGeneratingQR = "產生 QR Code 時發生錯誤"
    , correctFormErrors = "請修正表單中的錯誤。"
    }
