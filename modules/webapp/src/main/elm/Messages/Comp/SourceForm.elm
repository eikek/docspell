{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.SourceForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.Language exposing (Language)
import Messages.Basics
import Messages.Comp.TagDropdown
import Messages.Data.Language


type alias Texts =
    { basics : Messages.Basics.Texts
    , tagDropdown : Messages.Comp.TagDropdown.Texts
    , description : String
    , enabled : String
    , priority : String
    , priorityInfo : String
    , metadata : String
    , metadataInfoText : String
    , folderInfo : String
    , tagsInfo : String
    , fileFilter : String
    , fileFilterInfo : String
    , language : String
    , languageInfo : String
    , languageLabel : Language -> String
    , attachmentsOnly : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , tagDropdown = Messages.Comp.TagDropdown.gb
    , description = "Description"
    , enabled = "Enabled"
    , priority = "Priority"
    , priorityInfo = "The priority used by the scheduler when processing uploaded files."
    , metadata = "Metadata"
    , metadataInfoText =
        "Metadata specified here is automatically attached to each item uploaded "
            ++ "through this source, unless it is overriden in the upload request meta data. "
            ++ "Tags from the request are added to those defined here."
    , folderInfo = "Choose a folder to automatically put items into."
    , tagsInfo = "Choose tags that should be applied to items."
    , fileFilter = "File Filter"
    , fileFilterInfo = """

Specify a file glob to filter files when uploading archives
(e.g. for email and zip). For example, to only extract pdf files:
`*.pdf`. Globs can be combined via OR, like this: `*.pdf|mail.html`.

"""
    , language = "Language"
    , languageInfo =
        "Used for text extraction and analysis. The collective's "
            ++ "default language is used if not specified here."
    , languageLabel = Messages.Data.Language.gb
    , attachmentsOnly = "Only import attachments for e-mails"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , tagDropdown = Messages.Comp.TagDropdown.de
    , description = "Beschreibung"
    , enabled = "Aktiviert"
    , priority = "Priorität"
    , priorityInfo = "Die Priorität, die für die Hintergrundaufgabe zur Verarbeitung verwendet wird."
    , metadata = "Metadaten"
    , metadataInfoText =
        "Die hier definierten Metadaten werden automatisch an das Dokument angefügt, welches durch diese "
            ++ "Quelle hochgeladen wurde. Es kann im Hochladeformular direkt nochmals überschrieben "
            ++ "oder (bei Tags) erweitert werden."
    , folderInfo = "Wähle einen Ordner mit dem die Dokumente automatisch verknüpft werden sollen."
    , tagsInfo = "Wähle Tags, die automatisch angefügt werden sollen."
    , fileFilter = "Dateifilter"
    , fileFilterInfo = """

Hier kann ein "glob" definiert werden, um nur bestimmte Dateien *aus
Archiven* (zip oder E-Mail) zu importieren und die anderen zu
ignorieren. Zum Beispiel: um nur PDF-Dateien aus E-Mails zu
importieren: `*.pdf`. Globs können auch mittels OR kombiniert werden:
`*.pdf|mail.html`.

"""
    , language = "Sprache"
    , languageInfo =
        "Wird für die Texterkennung und -analyse verwendet. Die Standardsprache des Kollektivs "
            ++ "wird verwendet, falls hier nicht angegeben."
    , languageLabel = Messages.Data.Language.de
    , attachmentsOnly = "Bei E-Mails nur die Anhänge importieren"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , tagDropdown = Messages.Comp.TagDropdown.fr
    , description = "Description"
    , enabled = "Actif"
    , priority = "Priorité"
    , priorityInfo = "Ordre de priorité utilisé par le programmateur lors du traitement des fichiers envoyés."
    , metadata = "Metadonnées"
    , metadataInfoText =
        "Les métadonnées mentionnées ici sont automatiquement assignées à chaque fichier envoyé "
            ++ "via cette source, à moins d'être écrasées par les métadonnées de la requête d'envoi."
            ++ "Les tags de la requête sont ajoutés à ceux définis ici."
    , folderInfo = "Choisir le dossier où seront déposés automatiquement les documents."
    , tagsInfo = "Choisir les tags qui seront assignés aux documents."
    , fileFilter = "Filtre de fichier"
    , fileFilterInfo = """

Spécifier un filtre type 'glob' afin de filtrer les fichiers
à l'envoi d'archives (ex: pour mail et zip). Par Example, pour
extraire uniquement les fichiers pdf: `*.pdf`.
Les filtre 'glob' peuvent être combinés avec OR, comme cela:
`.pdf|mail.html`.

"""
    , language = "Langue"
    , languageInfo =
        "Utilisé pour l'extraction et l'analyse du texte. La langue"
            ++ "par défaut du groupe est utilisée, si rien n'est spécifié ici."
    , languageLabel = Messages.Data.Language.fr
    , attachmentsOnly = "Importer uniquement les pièces-jointes pour les mails."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , tagDropdown = Messages.Comp.TagDropdown.ja
    , description = "説明"
    , enabled = "有効"
    , priority = "優先度"
    , priorityInfo = "アップロードされたファイルを処理する際にスケジューラで使用される優先度です。"
    , metadata = "メタデータ"
    , metadataInfoText = "ここに指定したメタデータは、アップロードされる各アイテムに自動的に付与されます。 "
            ++ "through this source, unless it is overriden in the upload request meta data. "
            ++ "Tags from the request are added to those defined here."
    , folderInfo = "アイテムを自動的に格納するフォルダを選択してください。"
    , tagsInfo = "アイテムに適用するタグを選択してください。"
    , fileFilter = "ファイルフィルター"
    , fileFilterInfo = """

Specify a file glob to filter files when uploading archives
(e.g. for email and zip). For example, to only extract pdf files:
`*.pdf`. Globs can be combined via OR, like this: `*.pdf|mail.html`.

"""
    , language = "言語"
    , languageInfo = "テキストの抽出と分析に使用されます。コレクションの "
            ++ "指定しない場合は、コレクションの既定言語が使われます。"
    , languageLabel = Messages.Data.Language.ja
    , attachmentsOnly = "メールの添付ファイルのみをインポート"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , tagDropdown = Messages.Comp.TagDropdown.pt
    , description = "Descrição"
    , enabled = "Habilitado"
    , priority = "Prioridade"
    , priorityInfo = "A prioridade usada pelo agendador ao processar arquivos enviados."
    , metadata = "Metadados"
    , metadataInfoText =
        "Os metadados especificados aqui são anexados automaticamente a cada item enviado por "
            ++ "esta fonte, a menos que sejam sobrescritos nos metadados da solicitação de envio. "
            ++ "As etiquetas da solicitação são adicionadas às definidas aqui."
    , folderInfo = "Escolha uma pasta para colocar os itens automaticamente."
    , tagsInfo = "Escolha as etiquetas que devem ser aplicadas aos itens."
    , fileFilter = "Filtro de arquivos"
    , fileFilterInfo = """

Especifique um padrão de arquivo (glob) para filtrar arquivos ao enviar arquivos compactados
(ex.: para e-mail e zip). Por exemplo, para extrair apenas arquivos pdf:
`*.pdf`. Os padrões podem ser combinados via OU, assim: `*.pdf|mail.html`.

"""
    , language = "Idioma"
    , languageInfo =
        "Usado para extração e análise de texto. O idioma padrão "
            ++ "do coletivo será usado se não for especificado aqui."
    , languageLabel = Messages.Data.Language.pt
    , attachmentsOnly = "Importar somente anexos de e-mails"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , tagDropdown = Messages.Comp.TagDropdown.zh
    , description = "說明"
    , enabled = "已啟用"
    , priority = "優先順序"
    , priorityInfo = "排程器處理上傳檔案時使用的優先順序。"
    , metadata = "中繼資料"
    , metadataInfoText =
        "此處指定的中繼資料會自動附加到透過此來源上傳的每份文件，"
            ++ "除非上傳請求的中繼資料將其覆寫。"
            ++ "請求中的標籤會加入此處定義的標籤。"
    , folderInfo = "選擇要自動放入文件的資料夾。"
    , tagsInfo = "選擇要套用到文件的標籤。"
    , fileFilter = "檔案篩選"
    , fileFilterInfo = """

指定檔案 glob，以在上傳壓縮檔（例如電子郵件與 zip）
時篩選檔案。例如，僅擷取 PDF 檔案：
`*.pdf`。Glob 可透過 OR 組合，例如：`*.pdf|mail.html`。

"""
    , language = "語言"
    , languageInfo =
        "用於文字擷取與分析。若未在此指定，將使用群組的"
            ++ "預設語言。"
    , languageLabel = Messages.Data.Language.zh
    , attachmentsOnly = "電子郵件僅匯入附件"
    }
