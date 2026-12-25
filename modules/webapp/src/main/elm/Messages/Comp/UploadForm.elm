{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.UploadForm exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Data.Language exposing (Language)
import Messages.Basics
import Messages.Comp.Dropzone
import Messages.Data.Language


type alias Texts =
    { basics : Messages.Basics.Texts
    , dropzone : Messages.Comp.Dropzone.Texts
    , reset : String
    , allFilesOneItem : String
    , skipExistingFiles : String
    , processFiles : String
    , processFilesInfo : String
    , runAddons : String
    , runAddonsInfo : String
    , language : String
    , languageInfo : String
    , uploadErrorMessage : String
    , successBox :
        { allFilesUploaded : String
        , line1 : String
        , itemsPage : String
        , line2 : String
        , processingPage : String
        , line3 : String
        , storeOnlyLine1 : String
        , storeOnlyLine2 : String
        , storeOnlyLine3 : String
        , resetLine1 : String
        , reset : String
        , resetLine2 : String
        }
    , selectedFiles : String
    , languageLabel : Language -> String
    , flattenArchives : String
    , priority : String
    , priorityInfo : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , dropzone = Messages.Comp.Dropzone.gb
    , reset = "Reset"
    , allFilesOneItem = "All files are one single item"
    , skipExistingFiles = "Skip files already present in docspell"
    , processFiles = "Process files"
    , processFilesInfo =
        "If unchecked, files are stored as items without conversion, OCR or analysis. "
            ++ "Addons still run unless disabled below. File processing can be started later from the item."
    , runAddons = "Run addons"
    , runAddonsInfo =
        "Run final-process-item addons after upload. Addons can use custom data from the upload. "
            ++ "Uncheck together with Process files for a fully inert store-only upload."
    , language = "Language"
    , languageInfo =
        "Used for text extraction and analysis. The collective's "
            ++ "default language is used if not specified here."
    , uploadErrorMessage = "There were errors uploading some files."
    , successBox =
        { allFilesUploaded = "All files uploaded"
        , line1 =
            "Your files have been successfully uploaded. "
                ++ "They are now being processed. Check the "
        , itemsPage = "Items Page"
        , line2 = " later where the files will arrive eventually. Or go to the "
        , processingPage = "Processing Page"
        , line3 = " to view the current processing state."
        , storeOnlyLine1 =
            "Your files have been successfully uploaded and stored without processing. Check the "
        , storeOnlyLine2 = " where they are available."
        , storeOnlyLine3 = ""
        , resetLine1 = " Click "
        , reset = "Reset"
        , resetLine2 = " to upload more files."
        }
    , selectedFiles = "Selected Files"
    , languageLabel = Messages.Data.Language.gb
    , flattenArchives = "Extract zip file contents into separate items, in contrast to a single document with multiple attachments."
    , priority = "Priority"
    , priorityInfo = "The priority used by the scheduler when processing uploaded files."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , dropzone = Messages.Comp.Dropzone.de
    , reset = "Zurücksetzen"
    , allFilesOneItem = "Alle Dateien sind ein Dokument"
    , skipExistingFiles = "Lasse Dateien aus, die schon in Docspell sind"
    , processFiles = "Dateien verarbeiten"
    , processFilesInfo =
        "Wenn deaktiviert, werden Dateien als Dokumente gespeichert ohne Konvertierung, OCR oder Analyse. "
            ++ "Addons laufen weiterhin, sofern unten nicht deaktiviert. Die Dateiverarbeitung kann später am Dokument gestartet werden."
    , runAddons = "Addons ausführen"
    , runAddonsInfo =
        "Führt final-process-item Addons nach dem Upload aus. Addons können custom data aus dem Upload nutzen. "
            ++ "Zusammen mit deaktiviertem Dateien verarbeiten für ein rein speicherndes Upload."
    , language = "Sprache"
    , languageInfo =
        "Wird für Texterkennung und -analyse verwendet. Die Standardsprache des Kollektivs "
            ++ "wird verwendet, falls hier nicht angegeben."
    , uploadErrorMessage = "Es gab Fehler beim Hochladen der Dateien."
    , successBox =
        { allFilesUploaded = "Alle Dateien hochgeladen"
        , line1 =
            "Deine Dateien wurden erfolgreich hochgeladen und sie werden nun verarbeitet. "
                ++ "Gehe nachher zur "
        , itemsPage = "Hauptseite"
        , line2 = " wo die Dateien als Dokumente erscheinen werden oder gehe zur "
        , processingPage = "Verarbeitungsseite,"
        , line3 = " welche einen Einblick in den aktuellen Status gibt."
        , storeOnlyLine1 =
            "Deine Dateien wurden erfolgreich hochgeladen und ohne Verarbeitung gespeichert. Gehe zur "
        , storeOnlyLine2 = " wo sie als Dokumente verfügbar sind."
        , storeOnlyLine3 = ""
        , resetLine1 = " Klicke "
        , reset = "Zurücksetzen"
        , resetLine2 = " um weitere Dateien hochzuladen."
        }
    , selectedFiles = "Ausgewählte Dateien"
    , languageLabel = Messages.Data.Language.de
    , flattenArchives = "ZIP Dateien in separate Dokumente entpacken, anstatt ein Dokument mit mehreren Anhängen."
    , priority = "Priorität"
    , priorityInfo = "Die Priorität, die für die Hintergrundaufgabe zur Verarbeitung verwendet wird."
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , dropzone = Messages.Comp.Dropzone.fr
    , reset = "Recommencer"
    , allFilesOneItem = "Tous les fichiers ne sont qu'un seul document"
    , skipExistingFiles = "Ignorer les fichiers déjà présents dans docspell"
    , processFiles = "Traiter les fichiers"
    , processFilesInfo =
        "Si décoché, les fichiers sont enregistrés comme documents sans conversion, OCR ni analyse. "
            ++ "Les addons s'exécutent toujours sauf s'ils sont désactivés ci-dessous. Le traitement des fichiers peut être démarré plus tard depuis le document."
    , runAddons = "Exécuter les addons"
    , runAddonsInfo =
        "Exécute les addons final-process-item après l'envoi. Les addons peuvent utiliser les données personnalisées de l'envoi. "
            ++ "Décochez avec Traiter les fichiers pour un envoi purement en stockage."
    , language = "Langue"
    , languageInfo =
        "Utilisé pour l'extraction et l'analyse. Le langage par défaut"
            ++ "du groupe est utilisé si rien n'est spécifié."
    , uploadErrorMessage = "Erreurs lors du transfert des fichiers."
    , successBox =
        { allFilesUploaded = "Tous les transferts sont complétés."
        , line1 =
            "Les fichiers ont bien été envoyés"
                ++ "Ils sont en cours de traitement.  Rendez-vous aux"
        , itemsPage = "Documents"
        , line2 = " plus tard où les fichiers arrivent. Où rendez-vous à la "
        , processingPage = "File de traitement"
        , line3 = " afin de voir l'état du traitement."
        , storeOnlyLine1 =
            "Les fichiers ont bien été envoyés et enregistrés sans traitement. Rendez-vous aux "
        , storeOnlyLine2 = " où ils sont disponibles."
        , storeOnlyLine3 = ""
        , resetLine1 = " Cliquer sur "
        , reset = "Recommencer"
        , resetLine2 = " pour envoyer plus de fichier."
        }
    , selectedFiles = "Fichiers séléctionnés"
    , languageLabel = Messages.Data.Language.fr
    , flattenArchives = "Décompresser les fichiers ZIP dans des documents séparés au lieu de créer un document avec plusieurs pièces jointes."
    , priority = "Priorité"
    , priorityInfo = "Ordre de priorité utilisé par le programmateur lors du traitement des fichiers envoyés."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , dropzone = Messages.Comp.Dropzone.ja
    , reset = "リセット"
    , allFilesOneItem = "すべてのファイルが1つのアイテムとして扱われます"
    , skipExistingFiles = "Docspellに既に存在するファイルはスキップします"
    , processFiles = "ファイルを処理する"
    , processFilesInfo =
        "チェックを外すと、ファイルは変換・OCR・解析をせずにアイテムとして保存されます。"
            ++ "下で無効にしない限り、アドオンは実行されます。ファイルの処理は、あとでアイテムから開始できます。"
    , runAddons = "アドオンを実行する"
    , runAddonsInfo =
        "アップロード後に final-process-item のアドオンを実行します。アドオンはアップロード時のカスタムデータを使えます。"
            ++ "「ファイルを処理する」と一緒にチェックを外すと、保存だけを行うアップロードになります。"
    , language = "言語"
    , languageInfo = "テキスト抽出および分析に使用されます。コレクションの "
            ++ "指定しない場合は、コレクションの既定言語が使われます。"
    , uploadErrorMessage = "一部のファイルのアップロード中にエラーが発生しました。"
    , successBox =
        { allFilesUploaded = "すべてのファイルをアップロードしました"
        , line1 = "ファイルのアップロードが完了しました。 "
                ++ "They are now being processed. Check the "
        , itemsPage = "アイテムページ"
        , line2 = " 後でファイルが届く場所です。または "
        , processingPage = "処理ページ"
        , line3 = " で現在の処理状況を確認してください。"
        , storeOnlyLine1 =
            "ファイルのアップロードが完了し、処理せずに保存しました。"
        , storeOnlyLine2 = " で確認できます。"
        , storeOnlyLine3 = ""
        , resetLine1 = " をクリックして "
        , reset = "リセット"
        , resetLine2 = " 追加のファイルをアップロードします。"
        }
    , selectedFiles = "選択したファイル"
    , languageLabel = Messages.Data.Language.ja
    , flattenArchives = "zipファイルの内容を個別のアイテムとして展開します。複数の添付ファイルを含む単一のドキュメントとは異なります。"
    , priority = "優先度"
    , priorityInfo = "アップロードされたファイルの処理時にスケジューラーで使用される優先度です。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , dropzone = Messages.Comp.Dropzone.pt
    , reset = "Redefinir"
    , allFilesOneItem = "Todos os arquivos são um único item"
    , skipExistingFiles = "Ignorar arquivos já presentes no docspell"
    , processFiles = "Processar arquivos"
    , processFilesInfo =
        "Se desmarcado, os arquivos são armazenados como itens sem conversão, OCR ou análise. "
            ++ "Os addons ainda são executados, a menos que sejam desativados abaixo. O processamento dos arquivos pode ser iniciado depois a partir do item."
    , runAddons = "Executar addons"
    , runAddonsInfo =
        "Executa os addons final-process-item após o envio. Os addons podem usar dados personalizados do envio. "
            ++ "Desmarque junto com Processar arquivos para um envio apenas de armazenamento, sem nenhum processamento."
    , language = "Idioma"
    , languageInfo =
        "Usado para extração de texto e análise. O idioma padrão "
            ++ "do coletivo será usado se não for especificado aqui."
    , uploadErrorMessage = "Ocorreram erros ao enviar alguns arquivos."
    , successBox =
        { allFilesUploaded = "Todos os arquivos foram enviados"
        , line1 =
            "Seus arquivos foram enviados com sucesso. "
                ++ "Eles estão sendo processados agora. Verifique a "
        , itemsPage = "Página de itens"
        , line2 = " mais tarde, para onde os arquivos irão eventualmente. Ou vá para a "
        , processingPage = "Página de processamento"
        , line3 = " para ver o estado atual do processamento."
        , storeOnlyLine1 =
            "Seus arquivos foram enviados com sucesso e armazenados sem processamento. Verifique o "
        , storeOnlyLine2 = " onde eles estão disponíveis."
        , storeOnlyLine3 = ""
        , resetLine1 = " Clique em "
        , reset = "Redefinir"
        , resetLine2 = " para enviar mais arquivos."
        }
    , selectedFiles = "Arquivos selecionados"
    , languageLabel = Messages.Data.Language.pt
    , flattenArchives = "Extrair o conteúdo do arquivo zip em itens separados, em vez de criar um único item com vários anexos."
    , priority = "Prioridade"
    , priorityInfo = "A prioridade utilizada pelo agendador ao processar arquivos enviados."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , dropzone = Messages.Comp.Dropzone.zh
    , reset = "重設"
    , allFilesOneItem = "所有檔案合併為一份文件"
    , skipExistingFiles = "略過 Docspell 中已存在的檔案"
    , processFiles = "處理檔案"
    , processFilesInfo =
        "若未勾選，檔案將儲存為文件，但不進行轉換、OCR 或分析。"
            ++ "附加元件仍會執行，除非在下方停用。之後可從文件中開始處理檔案。"
    , runAddons = "執行附加元件"
    , runAddonsInfo =
        "上傳後執行 final-process-item 附加元件。附加元件可使用上傳的自訂資料。"
            ++ "與「處理檔案」一同取消勾選，即可進行完全不處理、僅儲存的上傳。"
    , language = "語言"
    , languageInfo =
        "用於文字擷取與分析。若未在此指定，將使用群組的"
            ++ "預設語言。"
    , uploadErrorMessage = "上傳部分檔案時發生錯誤。"
    , successBox =
        { allFilesUploaded = "所有檔案皆已上傳"
        , line1 =
            "您的檔案已成功上傳。"
                ++ "現在正在處理中。請查看"
        , itemsPage = "文件頁面"
        , line2 = "，檔案稍後會出現在那裡。或前往"
        , processingPage = "處理頁面"
        , line3 = "以檢視目前的處理狀態。"
        , storeOnlyLine1 =
            "您的檔案已成功上傳並儲存，未經處理。請查看"
        , storeOnlyLine2 = "，檔案已在那裡可供使用。"
        , storeOnlyLine3 = ""
        , resetLine1 = " 點擊「"
        , reset = "重設"
        , resetLine2 = "」以上傳更多檔案。"
        }
    , selectedFiles = "已選檔案"
    , languageLabel = Messages.Data.Language.zh
    , flattenArchives = "將 ZIP 檔案內容解壓為多份獨立文件，而非一份包含多個附件的文件。"
    , priority = "優先順序"
    , priorityInfo = "排程器處理上傳檔案時使用的優先順序。"
    }
