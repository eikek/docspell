{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.UiSettingsForm exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.Color exposing (Color)
import Data.Fields exposing (Field)
import Data.Pdf exposing (PdfMode)
import Messages.Basics
import Messages.Data.Color
import Messages.Data.Fields
import Messages.Data.PdfMode


type alias Texts =
    { basics : Messages.Basics.Texts
    , general : String
    , showSideMenuByDefault : String
    , uiLanguage : String
    , itemSearch : String
    , maxResultsPerPageInfo : Int -> String
    , maxResultsPerPage : String
    , showBasicSearchStatsByDefault : String
    , enablePowerSearch : String
    , itemCards : String
    , maxNoteSize : String
    , maxNoteSizeInfo : Int -> String
    , sizeOfItemPreview : String
    , cardTitlePattern : String
    , togglePatternHelpText : String
    , cardSubtitlePattern : String
    , searchMenu : String
    , searchMenuTagCount : String
    , searchMenuTagCountInfo : String
    , searchMenuCatCount : String
    , searchMenuCatCountInfo : String
    , searchMenuFolderCount : String
    , searchMenuFolderCountInfo : String
    , itemDetail : String
    , browserNativePdfView : String
    , keyboardShortcutLabel : String
    , tagCategoryColors : String
    , colorLabel : Color -> String
    , chooseTagColorLabel : String
    , tagColorDescription : String
    , fields : String
    , fieldsInfo : String
    , fieldLabel : Field -> String
    , templateHelpMessage : String
    , pdfMode : PdfMode -> String
    , resetLabel : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , general = "General"
    , showSideMenuByDefault = "Show side menu by default"
    , uiLanguage = "UI Language"
    , itemSearch = "Item Search"
    , maxResultsPerPageInfo =
        \max ->
            "Maximum results in one page when searching items. At most "
                ++ String.fromInt max
                ++ "."
    , maxResultsPerPage = "Page size"
    , showBasicSearchStatsByDefault = "Show basic search statistics by default"
    , enablePowerSearch = "Enable power-user search bar"
    , itemCards = "Item Cards"
    , maxNoteSize = "Max. Note Length"
    , maxNoteSizeInfo =
        \max ->
            "Maximum size of the item notes to display in card view. Between 0 - "
                ++ String.fromInt max
                ++ "."
    , sizeOfItemPreview = "Size of item preview"
    , cardTitlePattern = "Card Title Pattern"
    , togglePatternHelpText = "Toggle pattern help text"
    , cardSubtitlePattern = "Card Subtitle Pattern"
    , searchMenu = "Search Menu"
    , searchMenuTagCount = "Number of tags in search menu"
    , searchMenuTagCountInfo = "How many tags to display in search menu at once. Others can be expanded. Use 0 to always show all."
    , searchMenuCatCount = "Number of categories in search menu"
    , searchMenuCatCountInfo = "How many categories to display in search menu at once. Others can be expanded. Use 0 to always show all."
    , searchMenuFolderCount = "Number of folders in search menu"
    , searchMenuFolderCountInfo = "How many folders to display in search menu at once. Other folders can be expanded. Use 0 to always show all."
    , itemDetail = "Item Detail"
    , browserNativePdfView = "Browser-native PDF preview"
    , keyboardShortcutLabel = "Use keyboard shortcuts for navigation and confirm/unconfirm with open edit menu."
    , tagCategoryColors = "Tag Category Colors"
    , colorLabel = Messages.Data.Color.gb
    , chooseTagColorLabel = "Choose color for tag categories"
    , tagColorDescription = "Tags can be represented differently based on their category."
    , fields = "Fields"
    , fieldsInfo = "Choose which fields to display in search and edit menus."
    , fieldLabel = Messages.Data.Fields.gb
    , templateHelpMessage =
        """
A pattern allows to customize the title and subtitle of each card.
Variables expressions are enclosed in `{{` and `}}`, other text is
used as-is. The following variables are available:

- `{{name}}` the item name
- `{{source}}` the source the item was created from
- `{{folder}}` the items folder
- `{{corrOrg}}` the correspondent organization
- `{{corrPerson}}` the correspondent person
- `{{correspondent}}` both organization and person separated by a comma
- `{{concPerson}}` the concerning person
- `{{concEquip}}` the concerning equipment
- `{{concerning}}` both person and equipment separated by a comma
- `{{fileCount}}` the number of attachments of this item
- `{{dateLong}}` the item date as full formatted date
- `{{dateShort}}` the item date as short formatted date (yyyy/mm/dd)
- `{{dueDateLong}}` the item due date as full formatted date
- `{{dueDateShort}}` the item due date as short formatted date (yyyy/mm/dd)
- `{{direction}}` the items direction values as string

If some variable is not present, an empty string is rendered. You can
combine multiple variables with `|` to use the first non-empty one,
for example `{{corrOrg|corrPerson|-}}` would render the organization
and if that is not present the person. If both are absent a dash `-`
is rendered.
"""
    , pdfMode = Messages.Data.PdfMode.gb
    , resetLabel = "Reset"
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , general = "Allgemein"
    , showSideMenuByDefault = "Menü an der linken Seite standardmäßig anzeigen"
    , uiLanguage = "Sprache der Oberfläche"
    , itemSearch = "Suchansicht"
    , maxResultsPerPageInfo =
        \max ->
            "Maximale Anzahl von Resultaten in einer Seite. Maximal "
                ++ String.fromInt max
                ++ "."
    , maxResultsPerPage = "Anzahl pro Seite"
    , showBasicSearchStatsByDefault = "Zeige einfache Statistiken zum Suchresultat an"
    , enablePowerSearch = "Die 'Power-Suche' aktivieren"
    , itemCards = "Kachelansicht"
    , maxNoteSize = "Max. Länge der Notizen"
    , maxNoteSizeInfo =
        \max ->
            "Maximale Länge der Notizen, die in der Kachel dargestellt werden. Zwischen 0 - "
                ++ String.fromInt max
                ++ "."
    , sizeOfItemPreview = "Größe der Vorschau (kann bei Feldern unten ganz ausgeschaltet werden)"
    , cardTitlePattern = "Titelvorlage der Kachel"
    , togglePatternHelpText = "Hilfe anzeigen/ausblenden"
    , cardSubtitlePattern = "Untertitelvorlage der Kachel"
    , searchMenu = "Suchmenü"
    , searchMenuTagCount = "Anzahl von Tags"
    , searchMenuTagCountInfo = "So viele Tags werden im Suchmenü gleichzeitig dargestellt. Weitere können ausgeklappt werden. Verwende 0, um alle anzuzeigen."
    , searchMenuCatCount = "Anzahl Tag-Kategorien"
    , searchMenuCatCountInfo = "So viele Tag-Kategorien werden gleichzeitig im Suchmenü dargestellt. Weitere können ausgeklappt werden. Verwende 0, um alle anzuzeigen."
    , searchMenuFolderCount = "Anzahl von Ordnern"
    , searchMenuFolderCountInfo = "So viele Ordner werden gleichzeitig im Suchmenü dargestellt. Weitere können ausgeklappt werden. Verwende 0, um alle anzuzeigen."
    , itemDetail = "Detailansicht"
    , browserNativePdfView = "Browsereigene PDF-Vorschau"
    , keyboardShortcutLabel = "Aktivere Tastenkürzel zur Navigation und zum Bestätigen der Metadaten"
    , tagCategoryColors = "Tag-Kategoriefarben"
    , colorLabel = Messages.Data.Color.de
    , chooseTagColorLabel = "Wähle eine Farbe für eine Tag-Kategorie"
    , tagColorDescription = "Tags können anhand ihrer Kategorie verschieden dargestellt werden."
    , fields = "Felder"
    , fieldsInfo = "Wähle welche Felder angezeigt werden sollen und welche nicht"
    , fieldLabel = Messages.Data.Fields.de
    , templateHelpMessage =
        """
Eine Vorlage erlaubt es, den Titel und Untertitel einer Kachel
individuell anzupassen. Dabei werden Variablen innerhalb `{{` und `}}`
verwendet. Anderer Text wird wörtlich dargestellt. Die folgenden
Variablen sind verfügbar:

- `{{name}}` Der Name
- `{{source}}` die Quelle durch welche das Dokument entstand
- `{{folder}}` der Ordner
- `{{corrOrg}}` die korrespondierende Organisation
- `{{corrPerson}}` die korrespondierende Person
- `{{correspondent}}` Organisation und Person, getrennt durch ein Komma
- `{{concPerson}}` die betreffende Person
- `{{concEquip}}` die betreffende Aussstattung
- `{{concerning}}` Person und Ausstattung, getrennt durch ein Komma
- `{{fileCount}}` die Anzahl von Anhängen
- `{{dateLong}}` das Datum lang formatiert
- `{{dateShort}}` das Datum kurz formatiert (yyyy/mm/dd)
- `{{dueDateLong}}` das Fälligkeitsdatum lang formatiert
- `{{dueDateShort}}` das Fälligkeitsdatum kurz formatiert (yyyy/mm/dd)
- `{{direction}}` die Richtung

Wenn eine Variable nicht vorhanden ist, wird eine leere Zeichenkette
geschrieben. Mit einem `|` können mehrere Variablen hintereinander
verknüpft werden, bis zur ersten die einen Wert enthält. Zum Beispiel:
`{{corrOrg|corrPerson|-}}` würde entweder die Organisation darstellen
oder, wenn diese leer ist, die Person. Sind beide leer wird ein `-`
dargestellt.
"""
    , pdfMode = Messages.Data.PdfMode.de
    , resetLabel = "Zurücksetzen"
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , general = "Général"
    , showSideMenuByDefault = "Afficher le menu latéral par défaut"
    , uiLanguage = "Langue de l'interface"
    , itemSearch = "Recherche de document"
    , maxResultsPerPageInfo =
        \max ->
            "Nombre maximum de résultats  par page. Au plus "
                ++ String.fromInt max
                ++ "."
    , maxResultsPerPage = "Résultats par page"
    , showBasicSearchStatsByDefault = "Afficher les statistiques de base par défaut"
    , enablePowerSearch = "Activer la barre de recherche avancée"
    , itemCards = "Carte des documents"
    , maxNoteSize = "Longueur max. par note"
    , maxNoteSizeInfo =
        \max ->
            "Longueur maximale de la note à afficher entre 0 - "
                ++ String.fromInt max
                ++ "."
    , sizeOfItemPreview = "Taille de l'aperçu des documents"
    , cardTitlePattern = "Gabarit du titre"
    , togglePatternHelpText = "Afficher/masquer le texte d'aide des gabarits"
    , cardSubtitlePattern = "Gabarit du sous-titre"
    , searchMenu = "Menu de recherche"
    , searchMenuTagCount = "Nombre de tag dans le menu de recherche"
    , searchMenuTagCountInfo = "Combien de tag afficher dans le menu de recherche à la fois. Les autres peuvent être déroulés. Mettre 0 pour toujours tout afficher."
    , searchMenuCatCount = "Nombre de catégorie dans le menu de recherche"
    , searchMenuCatCountInfo = "Combien de catégorie afficher dans le menu de recherche à la fois. Les autres peuvent être déroulés. Mettre 0 pour toujours tout afficher."
    , searchMenuFolderCount = "Nombre de dossier dans le menu de recherche"
    , searchMenuFolderCountInfo = "Combien de dossier afficher dans le menu de recherche à la fois. Les autres peuvent être déroulés. Mettre 0 pour toujours tout afficher."
    , itemDetail = "Détail d'un document"
    , browserNativePdfView = "Aperçu PDF natif du navigateur"
    , keyboardShortcutLabel = "Utiliser les raccourcis claviers pour la navigation/valider/invalider avec les menu d'édition ouvert."
    , tagCategoryColors = "Couleur des catégories de tag"
    , colorLabel = Messages.Data.Color.fr
    , chooseTagColorLabel = "Choisir les couleurs des catéories de tag"
    , tagColorDescription = "Les tags peuvent être affichés différement selon leur catégorie."
    , fields = "Champs"
    , fieldsInfo = "Choisir quels champs affichés dans les menus d'édition et de recherche."
    , fieldLabel = Messages.Data.Fields.fr
    , templateHelpMessage =
        """
Un gabarit permet de personnaliser les titre et sous titre de chaque carte.
Les variables sont encadrées par `{{` and `}}`, le reste du texte est utilisé
comme tel. Les variables suivantes sont disponible:

- `{{name}}` nom du document
- `{{source}}` la source d'origine du document
- `{{folder}}` le dossier du document
- `{{corrOrg}}` l'organisation correspondante
- `{{corrPerson}}` la personne correspondante
- `{{correspondent}}` les deux organisation et personne séparées par une virgule
- `{{concPerson}}` la personne concernée
- `{{concEquip}}` l'équipement concerné
- `{{concerning}}` les deux equipement et personne séparés par une virgule
- `{{fileCount}}` le nombre de fichier du document
- `{{dateLong}}` La date  complète du document
- `{{dateShort}}` la date numérique du document (jj/mm/aaaa)
- `{{dueDateLong}}` La date d'échance complète du document
- `{{dueDateShort}}` La date numérique d'échéance du document (jj/mm/aaaa)
- `{{direction}}` La direction/sens du document

Si une variable n'est pas présente, une chaine de charactère vide remplace. Il est
possible de combiner plusieurs variables avec `|`, la première non vide sera utilisée.
Par example: `{{corrOrg|corrPerson|-}}` affichera l'organisation si présente, la personne
si organisation est absente et enfin `-` si les 2 sont absentes.
"""
    , pdfMode = Messages.Data.PdfMode.fr
    , resetLabel = "Remise à zéro"
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , general = "全般"
    , showSideMenuByDefault = "サイドメニューをデフォルトで表示"
    , uiLanguage = "UI 言語"
    , itemSearch = "アイテム検索"
    , maxResultsPerPageInfo =
        \max ->
            "Maximum results in one page when searching items. At most "
                ++ String.fromInt max
                ++ "."
    , maxResultsPerPage = "ページあたりの件数"
    , showBasicSearchStatsByDefault = "基本検索統計をデフォルトで表示"
    , enablePowerSearch = "パワーユーザー用検索バーを有効にする"
    , itemCards = "アイテムカード"
    , maxNoteSize = "最大ノートの長さ"
    , maxNoteSizeInfo =
        \max ->
            "Maximum size of the item notes to display in card view. Between 0 - "
                ++ String.fromInt max
                ++ "."
    , sizeOfItemPreview = "アイテムプレビューのサイズ"
    , cardTitlePattern = "カードタイトルのパターン"
    , togglePatternHelpText = "パターンのヘルプテキストを切り替え"
    , cardSubtitlePattern = "カードサブタイトルのパターン"
    , searchMenu = "検索メニュー"
    , searchMenuTagCount = "検索メニュー内のタグ数"
    , searchMenuTagCountInfo = "検索メニューに一度に表示するタグの数です。それ以外は展開して表示されます。すべて常に表示する場合は0を使用してください。"
    , searchMenuCatCount = "検索メニューのカテゴリ数"
    , searchMenuCatCountInfo = "検索メニューに同時に表示するカテゴリ数です。それ以外は展開して表示されます。0を指定すると常にすべてを表示します。"
    , searchMenuFolderCount = "検索メニューのフォルダ数"
    , searchMenuFolderCountInfo = "検索メニューに同時に表示するフォルダ数です。その他のフォルダは展開して表示されます。0を指定すると常にすべてを表示します。"
    , itemDetail = "アイテム詳細"
    , browserNativePdfView = "ブラウザ標準のPDFプレビュー"
    , keyboardShortcutLabel = "ナビゲーションにはキーボードショートカットを使用し、編集メニューを開いた状態で確定または取消を行ってください。"
    , tagCategoryColors = "タグカテゴリの色"
    , colorLabel = Messages.Data.Color.ja
    , chooseTagColorLabel = "タグカテゴリの色を選択"
    , tagColorDescription = "タグはカテゴリに基づいて異なる表示になる場合があります。"
    , fields = "フィールド"
    , fieldsInfo = "検索および編集メニューに表示するフィールドを選択します。"
    , fieldLabel = Messages.Data.Fields.ja
    , templateHelpMessage =
        """
A pattern allows to customize the title and subtitle of each card.
Variables expressions are enclosed in `{{` and `}}`, other text is
used as-is. The following variables are available:

- `{{name}}` the item name
- `{{source}}` the source the item was created from
- `{{folder}}` the items folder
- `{{corrOrg}}` the correspondent organization
- `{{corrPerson}}` the correspondent person
- `{{correspondent}}` both organization and person separated by a comma
- `{{concPerson}}` the concerning person
- `{{concEquip}}` the concerning equipment
- `{{concerning}}` both person and equipment separated by a comma
- `{{fileCount}}` the number of attachments of this item
- `{{dateLong}}` the item date as full formatted date
- `{{dateShort}}` the item date as short formatted date (yyyy/mm/dd)
- `{{dueDateLong}}` the item due date as full formatted date
- `{{dueDateShort}}` the item due date as short formatted date (yyyy/mm/dd)
- `{{direction}}` the items direction values as string

If some variable is not present, an empty string is rendered. You can
combine multiple variables with `|` to use the first non-empty one,
for example `{{corrOrg|corrPerson|-}}` would render the organization
and if that is not present the person. If both are absent a dash `-`
is rendered.
"""
    , pdfMode = Messages.Data.PdfMode.ja
    , resetLabel = "リセット"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , general = "Geral"
    , showSideMenuByDefault = "Exibir menu lateral por padrão"
    , uiLanguage = "Idioma da interface"
    , itemSearch = "Busca de itens"
    , maxResultsPerPageInfo =
        \max ->
            "Resultados máximos em uma página ao buscar itens. No máximo "
                ++ String.fromInt max
                ++ "."
    , maxResultsPerPage = "Tamanho da página"
    , showBasicSearchStatsByDefault = "Exibir estatísticas básicas de busca por padrão"
    , enablePowerSearch = "Habilitar barra de busca avançada"
    , itemCards = "Cartões de itens"
    , maxNoteSize = "Tamanho máx. da nota"
    , maxNoteSizeInfo =
        \max ->
            "Tamanho máximo das notas do item para exibir na visualização em cartão. Entre 0 - "
                ++ String.fromInt max
                ++ "."
    , sizeOfItemPreview = "Tamanho da prévia do item"
    , cardTitlePattern = "Padrão do título do cartão"
    , togglePatternHelpText = "Alternar texto de ajuda do padrão"
    , cardSubtitlePattern = "Padrão do subtítulo do cartão"
    , searchMenu = "Menu de busca"
    , searchMenuTagCount = "Número de etiquetas no menu de busca"
    , searchMenuTagCountInfo = "Quantas etiquetas exibir no menu de busca de uma só vez. Outras podem ser expandidas. Use 0 para sempre exibir todas."
    , searchMenuCatCount = "Número de categorias no menu de busca"
    , searchMenuCatCountInfo = "Quantas categorias exibir no menu de busca de uma só vez. Outras podem ser expandidas. Use 0 para sempre mostrar todas."
    , searchMenuFolderCount = "Número de pastas no menu de busca"
    , searchMenuFolderCountInfo = "Quantas pastas exibir no menu de busca de uma só vez. Outras pastas podem ser expandidas. Use 0 para sempre mostrar todas."
    , itemDetail = "Detalhes do Item"
    , browserNativePdfView = "Pré-visualização de PDF nativa do navegador"
    , keyboardShortcutLabel = "Usar atalhos de teclado para navegação e confirmar/desconfirmar com o menu de edição aberto."
    , tagCategoryColors = "Cores das categorias de etiquetas"
    , colorLabel = Messages.Data.Color.pt
    , chooseTagColorLabel = "Escolha a cor para as categorias de etiquetas"
    , tagColorDescription = "As etiquetas podem ser representadas de forma diferente com base em sua categoria."
    , fields = "Campos"
    , fieldsInfo = "Escolha quais campos exibir nos menus de busca e edição."
    , fieldLabel = Messages.Data.Fields.pt
    , templateHelpMessage =
        """
Um padrão permite personalizar o título e o subtítulo de cada cartão.
Expressões de variáveis são envolvidas por `{{` e `}}`, outros textos são
usados como estão. As seguintes variáveis estão disponíveis:

- `{{name}}` o nome do item
- `{{source}}` a origem a partir da qual o item foi criado
- `{{folder}}` a pasta do item
- `{{corrOrg}}` a organização correspondente
- `{{corrPerson}}` a pessoa correspondente
- `{{correspondent}}` ambas a organização e a pessoa separadas por vírgula
- `{{concPerson}}` a pessoa referente
- `{{concEquip}}` o equipamento referente
- `{{concerning}}` ambos a pessoa e o equipamento separados por vírgula
- `{{fileCount}}` o número de anexos deste item
- `{{dateLong}}` a data do item formatada por extenso
- `{{dateShort}}` a data do item formatada de forma curta (aaaa/mm/dd)
- `{{dueDateLong}}` a data de vencimento do item formatada por extenso
- `{{dueDateShort}}` a data de vencimento do item formatada de forma curta (aaaa/mm/dd)
- `{{direction}}` os valores de direção do item como texto

Se alguma variável não estiver presente, uma string vazia é exibida. Você pode
combinar múltiplas variáveis com `|` para usar a primeira não vazia, por exemplo 
`{{corrOrg|corrPerson|-}}` exibirá a organização e, se ela não estiver presente,
 a pessoa. Se ambas estiverem ausentes, um hífen `-` será exibido.
"""
    , pdfMode = Messages.Data.PdfMode.pt
    , resetLabel = "Redefinir"
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , general = "一般"
    , showSideMenuByDefault = "預設顯示側邊選單"
    , uiLanguage = "介面語言"
    , itemSearch = "文件搜尋"
    , maxResultsPerPageInfo =
        \max ->
            "搜尋文件時每頁顯示的結果數量上限，最多 "
                ++ String.fromInt max
                ++ "。"
    , maxResultsPerPage = "每頁數量"
    , showBasicSearchStatsByDefault = "預設顯示基本搜尋統計"
    , enablePowerSearch = "啟用進階搜尋列"
    , itemCards = "文件卡片"
    , maxNoteSize = "備註長度上限"
    , maxNoteSizeInfo =
        \max ->
            "卡片檢視中顯示的文件備註大小上限，介於 0 - "
                ++ String.fromInt max
                ++ "。"
    , sizeOfItemPreview = "文件預覽大小"
    , cardTitlePattern = "卡片標題格式"
    , togglePatternHelpText = "切換格式說明文字"
    , cardSubtitlePattern = "卡片副標題格式"
    , searchMenu = "搜尋選單"
    , searchMenuTagCount = "搜尋選單中的標籤數量"
    , searchMenuTagCountInfo = "搜尋選單中一次顯示的標籤數量，其餘可展開查看。0 表示永遠顯示全部。"
    , searchMenuCatCount = "搜尋選單中的類別數量"
    , searchMenuCatCountInfo = "搜尋選單中一次顯示的類別數量，其餘可展開查看。0 表示永遠顯示全部。"
    , searchMenuFolderCount = "搜尋選單中的資料夾數量"
    , searchMenuFolderCountInfo = "搜尋選單中一次顯示的資料夾數量，其餘可展開查看。0 表示永遠顯示全部。"
    , itemDetail = "文件詳細資料"
    , browserNativePdfView = "瀏覽器原生 PDF 預覽"
    , keyboardShortcutLabel = "使用鍵盤快速鍵進行導覽，並在開啟編輯選單時確認／取消確認。"
    , tagCategoryColors = "標籤類別顏色"
    , colorLabel = Messages.Data.Color.zh
    , chooseTagColorLabel = "選擇標籤類別顏色"
    , tagColorDescription = "標籤可依其類別以不同方式呈現。"
    , fields = "欄位"
    , fieldsInfo = "選擇要在搜尋與編輯選單中顯示的欄位。"
    , fieldLabel = Messages.Data.Fields.zh
    , templateHelpMessage =
        """
格式可用來自訂每張卡片的標題與副標題。
變數運算式以 `{{` 與 `}}` 包圍，其他文字則
原樣使用。可用變數如下：

- `{{name}}` 文件名稱
- `{{source}}` 文件建立的來源
- `{{folder}}` 文件所在的資料夾
- `{{corrOrg}}` 往來組織
- `{{corrPerson}}` 往來人員
- `{{correspondent}}` 組織與人員，以逗號分隔
- `{{concPerson}}` 相關人員
- `{{concEquip}}` 相關設備
- `{{concerning}}` 人員與設備，以逗號分隔
- `{{fileCount}}` 此文件的附件數量
- `{{dateLong}}` 文件日期（完整格式）
- `{{dateShort}}` 文件日期（簡短格式，yyyy/mm/dd）
- `{{dueDateLong}}` 文件到期日（完整格式）
- `{{dueDateShort}}` 文件到期日（簡短格式，yyyy/mm/dd）
- `{{direction}}` 文件方向值（字串）

若某個變數不存在，將呈現為空字串。您可以
使用 `|` 組合多個變數，採用第一個非空值，
例如 `{{corrOrg|corrPerson|-}}` 會呈現組織，
若組織不存在則呈現人員；若兩者皆不存在，
則呈現連字號 `-`。
"""
    , pdfMode = Messages.Data.PdfMode.zh
    , resetLabel = "重設"
    }
