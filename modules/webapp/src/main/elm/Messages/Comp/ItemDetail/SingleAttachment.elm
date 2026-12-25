{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemDetail.SingleAttachment exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Messages.Comp.AttachmentMeta
import Messages.Comp.ItemDetail.ConfirmModal


type alias Texts =
    { attachmentMeta : Messages.Comp.AttachmentMeta.Texts
    , confirmModal : Messages.Comp.ItemDetail.ConfirmModal.Texts
    , noName : String
    , openFileInNewTab : String
    , downloadFile : String
    , renameFile : String
    , downloadOriginalArchiveFile : String
    , originalFile : String
    , renderPdfByBrowser : String
    , viewExtractedData : String
    , reprocessFile : String
    , deleteThisFile : String
    , selectModeTitle : String
    , exitSelectMode : String
    , deleteAttachments : String
    , showQrCode : String
    }


gb : TimeZone -> Texts
gb tz =
    { attachmentMeta = Messages.Comp.AttachmentMeta.gb tz
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.gb
    , noName = "No name"
    , openFileInNewTab = "Open file in new tab"
    , downloadFile = "Download file"
    , renameFile = "Rename file"
    , downloadOriginalArchiveFile = "Download original archive"
    , originalFile = "Original file"
    , renderPdfByBrowser = "Render pdf by browser"
    , viewExtractedData = "View extracted data"
    , reprocessFile = "Re-process this file"
    , deleteThisFile = "Delete this file"
    , selectModeTitle = "Select Mode"
    , exitSelectMode = "Exit Select Mode"
    , deleteAttachments = "Delete attachments"
    , showQrCode = "Show URL as QR code"
    }


de : TimeZone -> Texts
de tz =
    { attachmentMeta = Messages.Comp.AttachmentMeta.de tz
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.de
    , noName = "Kein Name"
    , openFileInNewTab = "Anhang im neuen Tab öffnen"
    , downloadFile = "Anhang herunterladen"
    , renameFile = "Anhang umbenennen"
    , downloadOriginalArchiveFile = "Originale Archivdatei herunterladen"
    , originalFile = "Originaldatei"
    , renderPdfByBrowser = "PDF nativ durch Browser rendern"
    , viewExtractedData = "Extrahierte Daten ansehen"
    , reprocessFile = "Anhang nochmal verarbeiten"
    , deleteThisFile = "Anhang löschen"
    , selectModeTitle = "Auswahlmodus"
    , exitSelectMode = "Auswahlmodus beenden"
    , deleteAttachments = "Anhänge löschen"
    , showQrCode = "Link als QR Code anzeigen"
    }


fr : TimeZone -> Texts
fr tz =
    { attachmentMeta = Messages.Comp.AttachmentMeta.fr tz
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.fr
    , noName = "Sans nom"
    , openFileInNewTab = "Ouvrir le fichier dans un nouvel onglet"
    , downloadFile = "Télécharger le fichier"
    , renameFile = "Renommer le fichier"
    , downloadOriginalArchiveFile = "Télécharger l'archive original"
    , originalFile = "Fichier original"
    , renderPdfByBrowser = "Rendu des pdf pas le navigateur"
    , viewExtractedData = "Voir les données extraites"
    , reprocessFile = "Retraiter ce fichier"
    , deleteThisFile = "Supprimer ce fichier"
    , selectModeTitle = "Mode sélection"
    , exitSelectMode = "Quitter le mode sélection"
    , deleteAttachments = "Supprimer les pièces-jointes"
    , showQrCode = "Afficher l'URL en QR code"
    }


ja : TimeZone -> Texts
ja tz =
    { attachmentMeta = Messages.Comp.AttachmentMeta.ja tz
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.ja
    , noName = "名前なし"
    , openFileInNewTab = "新しいタブでファイルを開く"
    , downloadFile = "ファイルをダウンロード"
    , renameFile = "ファイル名を変更"
    , downloadOriginalArchiveFile = "オリジナルアーカイブをダウンロード"
    , originalFile = "元のファイル"
    , renderPdfByBrowser = "ブラウザでPDFをレンダリング"
    , viewExtractedData = "抽出データの表示"
    , reprocessFile = "このファイルを再処理"
    , deleteThisFile = "このファイルを削除"
    , selectModeTitle = "モードを選択"
    , exitSelectMode = "選択モードを終了"
    , deleteAttachments = "添付ファイルを削除"
    , showQrCode = "URLをQRコードで表示"
    }


pt : TimeZone -> Texts
pt tz =
    { attachmentMeta = Messages.Comp.AttachmentMeta.pt tz
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.pt
    , noName = "Sem nome"
    , openFileInNewTab = "Abrir arquivo em nova aba"
    , downloadFile = "Baixar arquivo"
    , renameFile = "Renomear arquivo"
    , downloadOriginalArchiveFile = "Baixar arquivo compactado original"
    , originalFile = "Arquivo original"
    , renderPdfByBrowser = "Renderizar PDF no navegador"
    , viewExtractedData = "Ver dados extraídos"
    , reprocessFile = "Reprocessar este arquivo"
    , deleteThisFile = "Excluir este arquivo"
    , selectModeTitle = "Modo de seleção"
    , exitSelectMode = "Sair do modo de seleção"
    , deleteAttachments = "Excluir anexos"
    , showQrCode = "Exibir URL como código QR"
    }


zh : TimeZone -> Texts
zh tz =
    { attachmentMeta = Messages.Comp.AttachmentMeta.zh tz
    , confirmModal = Messages.Comp.ItemDetail.ConfirmModal.zh
    , noName = "無名稱"
    , openFileInNewTab = "在新分頁開啟檔案"
    , downloadFile = "下載檔案"
    , renameFile = "重新命名檔案"
    , downloadOriginalArchiveFile = "下載原始壓縮檔"
    , originalFile = "原始檔案"
    , renderPdfByBrowser = "由瀏覽器呈現 PDF"
    , viewExtractedData = "檢視擷取的資料"
    , reprocessFile = "重新處理此檔案"
    , deleteThisFile = "刪除此檔案"
    , selectModeTitle = "選取模式"
    , exitSelectMode = "離開選取模式"
    , deleteAttachments = "刪除附件"
    , showQrCode = "以 QR Code 顯示 URL"
    }
