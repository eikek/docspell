{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemDetail.ConfirmModal exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics


type alias Texts =
    { basics : Messages.Basics.Texts
    , confirmReprocessItem : String -> String
    , confirmReprocessFile : String -> String
    , confirmDeleteItem : String
    , confirmDeleteFile : String
    , confirmDeleteAllFiles : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , confirmReprocessItem =
        \state ->
            if state == "created" then
                "Reprocessing this item may change its metadata, "
                    ++ "since it is unconfirmed. Do you want to proceed?"

            else
                "Reprocessing this item will not change its metadata, "
                    ++ "since it has been confirmed. Do you want to proceed?"
    , confirmReprocessFile =
        \state ->
            if state == "created" then
                "Reprocessing this file may change metadata of "
                    ++ "this item, since it is unconfirmed. Do you want to proceed?"

            else
                "Reprocessing this file will not change metadata of "
                    ++ "this item, since it has been confirmed. Do you want to proceed?"
    , confirmDeleteItem =
        "Really trash this item? It can be resurrected from trash for some time."
    , confirmDeleteFile = "Really delete this file?"
    , confirmDeleteAllFiles = "Really delete these files?"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , confirmReprocessItem =
        \state ->
            if state == "created" then
                "Durch die Neuverarbeitung dieses Dokuments können sich die Metadaten ändern, "
                    ++ "da sie nicht bestätigt sind. Möchtest du fortfahren?"

            else
                "Die Neuverarbeitung dieses Dokuments wird dessen Metadaten nicht beeinflussen, "
                    ++ "da sie nicht bestätigt wurden. Möchtest du fortfahren?"
    , confirmReprocessFile =
        \state ->
            if state == "created" then
                "Durch die Neuverarbeitung dieses Anhangs können sich die Metadaten des Dokuments ändern, "
                    ++ " da sie nicht bestätigt sind. Möchtest du fortfahren?"

            else
                "Die Neuverarbeitung dieses Anhangs wird die Metadaten des Dokuments nicht beeinflussen, "
                    ++ "da sie bereits bestätigt sind. Möchtest du fortfahren?"
    , confirmDeleteItem =
        "Dieses Dokument wirklich löschen? Es kann für einige Zeit aus dem Papierkorb wiederhergestellt werden."
    , confirmDeleteFile = "Diese Datei wirklich löschen?"
    , confirmDeleteAllFiles = "Die gewählten Dateien wirklich löschen?"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , confirmReprocessItem =
        \state ->
            if state == "created" then
                "Le retraitement du document peut affecter ses métadonnées,"
                    ++ " car il n'a pas été validé. Continuer ?"

            else
                "Le retraitement du document n'affectera pas ses métadonnées,"
                    ++ " car il a été validé. Continuer ?"
    , confirmReprocessFile =
        \state ->
            if state == "created" then
                "Le retraitement  de ce fichier peut affecter les métadonnées du document, "
                    ++ " car il n'a pas été validé.  Continuer ?"

            else
                "Le retraitement  de ce fichier n'affectera pas les métadonnées du document,  "
                    ++ " car il a été validé. Continuer ?"
    , confirmDeleteItem =
        "Confirmer la suppression du document ? Il pourra être récupéré via la corbeille pendant un temps."
    , confirmDeleteFile = "Confirmer la suppresion de ce fichier ?"
    , confirmDeleteAllFiles = "Confirmer la suppresion de tous ces fichiers ?"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , confirmReprocessItem =
        \state ->
            if state == "created" then
                "Reprocessing this item may change its metadata, "
                    ++ "since it is unconfirmed. Do you want to proceed?"

            else
                "Reprocessing this item will not change its metadata, "
                    ++ "since it has been confirmed. Do you want to proceed?"
    , confirmReprocessFile =
        \state ->
            if state == "created" then
                "Reprocessing this file may change metadata of "
                    ++ "this item, since it is unconfirmed. Do you want to proceed?"

            else
                "Reprocessing this file will not change metadata of "
                    ++ "this item, since it has been confirmed. Do you want to proceed?"
    , confirmDeleteItem = "本当にこの項目をゴミ箱に移動しますか？一定期間内であればゴミ箱から復元可能です。"
    , confirmDeleteFile = "本当にこのファイルを削除しますか？"
    , confirmDeleteAllFiles = "本当にこれらのファイルをすべて削除しますか？"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , confirmReprocessItem =
        \state ->
            if state == "created" then
                "Reprocessar este item pode alterar seus metadados, "
                    ++ "pois ele não está confirmado. Deseja prosseguir?"

            else
                "Reprocessar este item não alterará seus metadados, "
                    ++ "pois ele já foi confirmado. Deseja prosseguir?"
    , confirmReprocessFile =
        \state ->
            if state == "created" then
                "Reprocessar este arquivo pode alterar os metadados "
                    ++ "deste item, pois ele não está confirmado. Deseja prosseguir?"

            else
                "Reprocessar este arquivo não alterará os metadados "
                    ++ "deste item, pois ele já foi confirmado. Deseja prosseguir?"
    , confirmDeleteItem =
        "Deseja realmente mover este item para a lixeira? Ele poderá ser restaurado por algum tempo."
    , confirmDeleteFile = "Deseja realmente excluir este arquivo?"
    , confirmDeleteAllFiles = "Deseja realmente excluir estes arquivos?"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , confirmReprocessItem =
        \state ->
            if state == "created" then
                "重新處理此文件可能會變更其中繼資料，"
                    ++ "因為它尚未確認。要繼續嗎？"

            else
                "重新處理此文件不會變更其中繼資料，"
                    ++ "因為它已確認。要繼續嗎？"
    , confirmReprocessFile =
        \state ->
            if state == "created" then
                "重新處理此檔案可能會變更此文件的"
                    ++ "中繼資料，因為它尚未確認。要繼續嗎？"

            else
                "重新處理此檔案不會變更此文件的"
                    ++ "中繼資料，因為它已確認。要繼續嗎？"
    , confirmDeleteItem =
        "確定要將此文件移到垃圾桶嗎？一段時間內仍可從垃圾桶還原。"
    , confirmDeleteFile = "確定要刪除此檔案嗎？"
    , confirmDeleteAllFiles = "確定要刪除這些檔案嗎？"
    }
