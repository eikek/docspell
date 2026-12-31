{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemDetail.AddFilesForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Messages.Basics
import Messages.Comp.Dropzone


type alias Texts =
    { dropzone : Messages.Comp.Dropzone.Texts
    , basics : Messages.Basics.Texts
    , addMoreFilesToItem : String
    , reset : String
    , filesSubmittedInfo : String
    , refreshNow : String
    }


gb : Texts
gb =
    { dropzone = Messages.Comp.Dropzone.gb
    , basics = Messages.Basics.gb
    , addMoreFilesToItem = "Add more files to this item"
    , reset = "Reset"
    , filesSubmittedInfo =
        "All files have been uploaded. They are being processed, some data "
            ++ "may not be available immediately. "
    , refreshNow = "Refresh now"
    }


de : Texts
de =
    { dropzone = Messages.Comp.Dropzone.de
    , basics = Messages.Basics.de
    , addMoreFilesToItem = "Weitere Anhänge hinzufügen"
    , reset = "Zurücksetzen"
    , filesSubmittedInfo =
        "Alle Dateien wurden hochgeladen und werden jetzt verarbeitet. Einige Daten "
            ++ "sind evtl. noch nicht sofort verfügbar. "
    , refreshNow = "Neu laden"
    }


fr : Texts
fr =
    { dropzone = Messages.Comp.Dropzone.fr
    , basics = Messages.Basics.fr
    , addMoreFilesToItem = "Ajouter plus de fichier à ce document"
    , reset = "Reset"
    , filesSubmittedInfo =
        "Tous les fichiers ont été importés. Ils sont en cours de traitement, certains"
            ++ "peuvent ne pas être immédiatement disponible. "
    , refreshNow = "Rafraichir maintenant"
    }


ja : Texts
ja =
    { dropzone = Messages.Comp.Dropzone.ja
    , basics = Messages.Basics.ja
    , addMoreFilesToItem = "このアイテムにさらにファイルを追加する"
    , reset = "リセット"
    , filesSubmittedInfo = "すべてのファイルのアップロードが完了しました。現在処理中です。一部のデータ "
            ++ "may not be available immediately. "
    , refreshNow = "今すぐ更新"
    }


pt : Texts
pt =
    { dropzone = Messages.Comp.Dropzone.pt
    , basics = Messages.Basics.pt
    , addMoreFilesToItem = "Adicionar mais arquivos a este item"
    , reset = "Redefinir"
    , filesSubmittedInfo =
        "Todos os arquivos foram enviados. Eles estão sendo processados; alguns dados "
            ++ "podem não estar disponíveis imediatamente. "
    , refreshNow = "Atualizar agora"
    }


zh : Texts
zh =
    { dropzone = Messages.Comp.Dropzone.zh
    , basics = Messages.Basics.zh
    , addMoreFilesToItem = "為此文件新增更多檔案"
    , reset = "重設"
    , filesSubmittedInfo =
        "所有檔案皆已上傳，正在處理中，部分資料"
            ++ "可能無法立即取得。"
    , refreshNow = "立即重新整理"
    }
