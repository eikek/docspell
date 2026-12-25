{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ScanMailboxForm exposing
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
import Messages.Comp.CalEventInput
import Messages.Comp.HttpError
import Messages.Comp.TagDropdown


type alias Texts =
    { basics : Messages.Basics.Texts
    , calEventInput : Messages.Comp.CalEventInput.Texts
    , httpError : Http.Error -> String
    , tagDropdown : Messages.Comp.TagDropdown.Texts
    , reallyDeleteTask : String
    , startOnce : String
    , startNow : String
    , deleteThisTask : String
    , generalTab : String
    , processingTab : String
    , additionalFilterTab : String
    , postProcessingTab : String
    , metadataTab : String
    , scheduleTab : String
    , processingTabInfo : String
    , additionalFilterTabInfo : String
    , postProcessingTabInfo : String
    , metadataTabInfo : String
    , scheduleTabInfo : String
    , selectConnection : String
    , enableDisable : String
    , mailbox : String
    , summary : String
    , summaryInfo : String
    , connectionInfo : String
    , folders : String
    , foldersInfo : String
    , receivedHoursInfo : String
    , receivedHoursLabel : String
    , fileFilter : String
    , fileFilterInfo : String
    , subjectFilter : String
    , subjectFilterInfo : String
    , postProcessingLabel : String
    , postProcessingInfo : String
    , targetFolder : String
    , targetFolderInfo : String
    , deleteMailLabel : String
    , deleteMailInfo : String
    , itemDirection : String
    , automatic : String
    , itemDirectionInfo : String
    , itemFolder : String
    , itemFolderInfo : String
    , tagsInfo : String
    , documentLanguage : String
    , documentLanguageInfo : String
    , scanRecursivelyInfo : String
    , scanRecursivelyLabel : String
    , schedule : String
    , scheduleClickForHelp : String
    , scheduleInfo : String
    , connectionMissing : String
    , noProcessingFolders : String
    , invalidCalEvent : String
    , attachmentsOnlyLabel : String
    , attachmentsOnlyInfo : String
    , save : String
    , saveNewTitle : String
    , updateTitle : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , calEventInput = Messages.Comp.CalEventInput.gb tz
    , httpError = Messages.Comp.HttpError.gb
    , tagDropdown = Messages.Comp.TagDropdown.gb
    , reallyDeleteTask = "Really delete this scan mailbox task?"
    , startOnce = "Start Once"
    , startNow = "Start this task now"
    , deleteThisTask = "Delete this task"
    , generalTab = "General"
    , processingTab = "Processing"
    , additionalFilterTab = "Additional Filter"
    , postProcessingTab = "Post Processing"
    , metadataTab = "Metadata"
    , scheduleTab = "Schedule"
    , processingTabInfo = "These settings define which mails are fetched from the mail server."
    , additionalFilterTabInfo = "These filters are applied to mails that have been fetched from the mailbox to select those that should be imported."
    , postProcessingTabInfo = "This defines what happens to mails that have been downloaded."
    , metadataTabInfo = "Define metadata that should be attached to all items created by this task."
    , scheduleTabInfo = "Define when mails should be imported."
    , selectConnection = "Select connection..."
    , enableDisable = "Enable or disable this task."
    , mailbox = "Mailbox"
    , summary = "Summary"
    , summaryInfo = "Some human readable name, only for displaying"
    , connectionInfo = "The IMAP connection to use for fetching mails."
    , folders = "Folders"
    , foldersInfo = "The folders to look for mails."
    , receivedHoursInfo = "Select mails newer than `now - receivedHours`"
    , receivedHoursLabel = "Received Since Hours"
    , fileFilter = "File Filter"
    , fileFilterInfo =
        "Specify a file glob to filter attachments. For example, to only extract pdf files: "
            ++ "`*.pdf`. If you want to include the mail body, allow html files or "
            ++ "`mail.html`. Globs can be combined via OR, like this: "
            ++ "`*.pdf|mail.html`. No file filter defaults to "
            ++ "`*` that includes all"
    , subjectFilter = "Subject Filter"
    , subjectFilterInfo =
        "Specify a file glob to filter mails by subject. For example: "
            ++ "`*Scanned Document*`. No file filter defaults to `*` that includes all."
    , postProcessingLabel = "Apply post-processing to all fetched mails."
    , postProcessingInfo =
        "When mails are fetched but not imported due to the 'Additional Filters', this flag can "
            ++ "control whether they should be moved to a target folder or deleted (whatever is "
            ++ "defined here) nevertheless. If unchecked only imported mails "
            ++ "are post-processed, others stay where they are."
    , targetFolder = "Target folder"
    , targetFolderInfo = "Move mails into this folder."
    , deleteMailLabel = "Delete imported mails"
    , deleteMailInfo =
        "Whether to delete all mails fetched by docspell. This only applies if "
            ++ "*target folder* is not set."
    , itemDirection = "Item direction"
    , automatic = "Automatic"
    , itemDirectionInfo =
        "Sets the direction for an item. If you know all mails are incoming or "
            ++ "outgoing, you can set it here. Otherwise it will be guessed from looking "
            ++ "at sender and receiver."
    , itemFolder = "Item Folder"
    , itemFolderInfo = "Put all items from this mailbox into the selected folder"
    , tagsInfo = "Choose tags that should be applied to items."
    , documentLanguage = "Language"
    , documentLanguageInfo =
        "Used for text extraction and text analysis. The "
            ++ "collective's default language is used, if not specified here."
    , scanRecursivelyInfo = "Scan the sub-folders of the given folders for emails too."
    , scanRecursivelyLabel = "Scan folders recursively"
    , schedule = "Schedule"
    , scheduleClickForHelp = "Click here for help"
    , scheduleInfo =
        "Specify how often and when this task should run. "
            ++ "Use English 3-letter weekdays. Either a single value, "
            ++ "a list (ex. 1,2,3), a range (ex. 1..3) or a '*' (meaning all) "
            ++ "is allowed for each part."
    , connectionMissing = "No E-Mail connections configured. Goto E-Mail Settings to add one."
    , noProcessingFolders = "No processing folders given."
    , invalidCalEvent = "The calendar event is not valid."
    , attachmentsOnlyLabel = "Only import e-mail attachments"
    , attachmentsOnlyInfo = "Discards the e-mail body and only imports the attachments."
    , save = "Save"
    , saveNewTitle = "Save a new task"
    , updateTitle = "Update the task"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , calEventInput = Messages.Comp.CalEventInput.de tz
    , httpError = Messages.Comp.HttpError.de
    , tagDropdown = Messages.Comp.TagDropdown.de
    , reallyDeleteTask = "Den Auftrag wirklich löschen?"
    , startOnce = "Jetzt starten"
    , startNow = "Den Auftrag sofort starten"
    , deleteThisTask = "Den Auftrag löschen"
    , generalTab = "Allgemein"
    , processingTab = "E-Mails abholen"
    , additionalFilterTab = "Zusätzliche Filter"
    , postProcessingTab = "Nachverarbeitung"
    , metadataTab = "Metadaten"
    , scheduleTab = "Zeitplan"
    , processingTabInfo = "Diese Einstellungen legen fest, welche E-Mails aus dem Postfach heruntergeladen werden."
    , additionalFilterTabInfo = "Diese Filter werden auf die bereits heruntergeladenen E-Mails angewendet und können nochmals E-Mails von der Verarbeitung ausschließen."
    , postProcessingTabInfo = "Hier wird definiert was mit den E-Mails passiert, die heruntergeladen wurden."
    , metadataTabInfo = "Welche Metadaten sollen den Dokumenten hinzugefügt werden."
    , scheduleTabInfo = "Wann und wie oft sollen die E-Mails abgerufen werden."
    , selectConnection = "Verbindung wählen…"
    , enableDisable = "Den Auftrag aktivieren oder deaktivieren"
    , mailbox = "Postfach"
    , summary = "Kurzbeschreibung"
    , summaryInfo = "Eine kurze, lesbare Zusammenfassung, nur für die Anzeige"
    , connectionInfo = "Die IMAP-Verbindung, die zum Abholen der E-Mails verwendet werden soll."
    , folders = "Postfachordner"
    , foldersInfo = "In diesem Ordner nach E-Mails suchen."
    , receivedHoursInfo = "E-Mails suchen, die neuer sind als `heute - empfangenSeit`"
    , receivedHoursLabel = "Empfangen seit (Stunden)"
    , fileFilter = "Dateifilter"
    , fileFilterInfo =
        "Verwende eine Glob zum Filtern von Anhängen. Zum Beispiel, um nur PDF-Anhänge aus den E-Mails zu holen: "
            ++ "`*.pdf`. Wenn auch der E-Mail-Inhalt verwendet werden soll, erlaube alle HTML-Dateien oder "
            ++ "`mail.html`. Globs können kombiniert werden mit ODER, wie z.B.: "
            ++ "`*.pdf|mail.html`. Wird kein Glob angegeben, ist es `*`, es werden alle Dateien verwendet."
    , subjectFilter = "Betrefffilter"
    , subjectFilterInfo =
        "Verwende einen Glob, um E-Mails anhand des Betreffs zu filtern. Zum Beispiel: "
            ++ "`*Scanned Document*`. Kein Filter bedeutet `*`, was jeden Betreff zulässt."
    , postProcessingLabel = "Wende die Nachverarbeitung auf alle heruntergeladenen E-Mails an."
    , postProcessingInfo = """
Heruntergeladene E-Mails, die aber durch die Filter nicht importiert wurden, können durch diese Option von der gesamten Nachverarbeitung ein- oder ausgeschlossen werden. Aktiviert: Die Nachbearbeitung wird bei allen E-Mails durchgeführt. Deaktiviert: Die Nachbearbeitung wird nur bei importierten E-Mails druchgeführt.
"""
    , targetFolder = "Zielordner"
    , targetFolderInfo = "E-Mails nach der Verarbeitung in diesen Ordner verschieben."
    , deleteMailLabel = "Importierte E-Mails löschen"
    , deleteMailInfo =
        "Importierte E-Mails aus dem Postfach löschen. E-Mails werden nur gelöscht falls *kein* Zielordner angegeben ist."
    , itemDirection = "Richtung"
    , automatic = "Automatisch"
    , itemDirectionInfo = """
Setzt die Senderichtung. Falls sie für alle E-Mails schon feststeht,
kann hier ein Wert für alle festgelegt werden. Bei 'Automatisch' wird auf den Sender und Empfänger geschaut, um eine Richtung zu erraten."""
    , itemFolder = "Ordner"
    , itemFolderInfo = "Alle Dokumente aus diesem Auftrag in den Ordner verschieben"
    , tagsInfo = "Wähle Tags, die den Dokumenten zugordnet werden"
    , documentLanguage = "Sprache"
    , documentLanguageInfo =
        "Wird für Texterkennung und -analyse verwendet. Die Standardsprache des Kollektivs "
            ++ "wird verwendet, falls hier nicht angegeben."
    , scanRecursivelyInfo = "Auch die Unterordner der gegebenen Ordner nach E-Mails durchsuchen."
    , scanRecursivelyLabel = "Ordner rekursiv scannen"
    , schedule = "Zeitplan"
    , scheduleClickForHelp = "Klicke für Hilfe"
    , scheduleInfo =
        "Gib an, wie oft und wann der Auftrag laufen soll. "
            ++ "Verwende englische 3-Buchstaben Wochentage. Entweder ein einzelner Wert, "
            ++ "eine Liste (wie `1,2,3`), eine Bereich (wie `1..3`) oder ein '*' (für alle) "
            ++ "ist mögich für jeden Teil."
    , connectionMissing = "Keine E-Mail-Verbindung definiert. Gehe zu den E-Mail-Einstellungen und füge eine hinzu."
    , noProcessingFolders = "Keine Postfachordner ausgewählt."
    , invalidCalEvent = "Das Kalenderereignis ist ungültig."
    , attachmentsOnlyLabel = "Nur Anhänge importieren"
    , attachmentsOnlyInfo = "Verwirft den E-Mail Text und importiert nur die Anhänge."
    , save = "Speichern"
    , saveNewTitle = "Einen neuen Auftrag speichern"
    , updateTitle = "Den Auftrag aktualisieren"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , calEventInput = Messages.Comp.CalEventInput.fr tz
    , httpError = Messages.Comp.HttpError.fr
    , tagDropdown = Messages.Comp.TagDropdown.fr
    , reallyDeleteTask = "Confirmer la suppression de cette tâche ?"
    , startOnce = "Exécuter une seule fois"
    , startNow = "Exécuter cette tâche maintenant"
    , deleteThisTask = "Supprimer cette tâche"
    , generalTab = "Général"
    , processingTab = "En cours d'exécution"
    , additionalFilterTab = "Filtre additionnel"
    , postProcessingTab = "Traitement ad hoc"
    , metadataTab = "Metadonnées"
    , scheduleTab = "Programmation"
    , processingTabInfo = "Ces paramètres définissent quel mails sont récupérés sur la boite mail."
    , additionalFilterTabInfo = "Ces filtres sont aplliqués à tous les mails récupérés afin de trier ceux qui doivent être importés."
    , postProcessingTabInfo = "Ceci définit ce qui arrive aux mails qui sont importés"
    , metadataTabInfo = "Défini les métadonnées qui seront affectées à tous les documents créés par cette tâche."
    , scheduleTabInfo = "Defini quand les mails doivent être importés"
    , selectConnection = "Choisir une connexion..."
    , enableDisable = "Active ou désactive cette tâche."
    , mailbox = "Mailbox"
    , summary = "Résumé"
    , summaryInfo = "Un texte pour humain, uniquement pour affichage"
    , connectionInfo = "La connexion IMAP utilisée pour récupérer les mails"
    , folders = "Dossiers"
    , foldersInfo = "Le dossier où chercher les mails"
    , receivedHoursInfo = "Sélectionner les mails plus récent que `maintenant - HeureDepuisRéception`"
    , receivedHoursLabel = "Heures depuis réception"
    , fileFilter = "Filtre de fichier"
    , fileFilterInfo =
        "Entrer un filtre 'glob' pour les pièces-jointes. Par example, pour extraire uniquement les pdf:"
            ++ " `*.pdf`. Pour inclure le corps du meassage, ajouter des fichiers html ou"
            ++ " `mail.html`. Les Globs peuvent être combinés avec OR:"
            ++ " `*.pdf|mail.html`. Aucun filtre par défaut correspond à `*`"
            ++ " qui revient à tout inclure"
    , subjectFilter = "Filtre de sujet"
    , subjectFilterInfo =
        "Entrer un filtre 'glob' s'appliquant au sujet. Par exemple: "
            ++ "`*Scanned Document*`. Aucun filtre correspond à `*` qui revient à tout inclure."
    , postProcessingLabel = "Appliquer le traitement add hoc tous les mails"
    , postProcessingInfo =
        "Quand des mails sont récupérés mais non importés du fait de 'filtres additionnels', cette option permet de "
            ++ "controler s'ils doivent être déplacés vers un dossier cible ou supprimés."
            ++ " Si non coché, seuls les mails importés bénéficient d'un traitement add hoc, les autres restent où ils sont."
    , targetFolder = "Dossier cible"
    , targetFolderInfo = "Déplacer les mails vers ce dossier"
    , deleteMailLabel = "Effacer les mails importés"
    , deleteMailInfo =
        "Supprimer ou non tous les mails importés dans docspell. Ceci ne s'applique que si le dossier cible n'est pas défini"
    , itemDirection = "Sens des documents"
    , automatic = "Automatique"
    , itemDirectionInfo =
        "Défini le sens pour un document. Si vous savez que tous les mails sont entrant ou sortant"
            ++ ", il est possible le fixer ici. Sinon ce sera déviné en regardant l'émetteur et le destinataire"
    , itemFolder = "Dossier documents"
    , itemFolderInfo = "Placer tous les documents d'une boite mail dans un dossier"
    , tagsInfo = "Choisir les tags à appliquer aux documents"
    , documentLanguage = "Langue"
    , documentLanguageInfo =
        "Utilisé pour l'extraction et l'analyse du texte. La langue"
            ++ "par défaut du groupe est utilisée, si non spécifié"
    , scanRecursivelyInfo = "Rechercher également les mails dans les sous-dossiers des dossiers spécifiés."
    , scanRecursivelyLabel = "Analyse récursive des dossiers"
    , schedule = "Programmation"
    , scheduleClickForHelp = "Cliquer pour l'aide"
    , scheduleInfo =
        "Spécifie la fréquence à laquelle cette tâche doit être lancée"
            ++ "Utiliser les jours de la semaine anglais en 3 lettres. Soit un valeur simple, "
            ++ "une liste (ex: 1,2,3), un interval (ex: 1..3) ou '*' (pour tous) "
            ++ "est autorisé pour chaque partie."
    , connectionMissing = "Pas de connexion mail configurée. Aller dans parmètres mail pour en ajouter une."
    , noProcessingFolders = "Pas de dossier de traitement donné"
    , invalidCalEvent = "L'événement calendaire n'est pas valide"
    , attachmentsOnlyLabel = "Importer uniquement les pièces-jointes"
    , attachmentsOnlyInfo = "Ignore le corps des messages et importe uniquement les pièces-jointes"
    , save = "Enregistrer"
    , saveNewTitle = "Enregistrer une nouvelle tâche"
    , updateTitle = "Mettre à jour la tâche"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , calEventInput = Messages.Comp.CalEventInput.ja tz
    , httpError = Messages.Comp.HttpError.ja
    , tagDropdown = Messages.Comp.TagDropdown.ja
    , reallyDeleteTask = "このスキャンメールボックスタスクを本当に削除しますか？"
    , startOnce = "一度だけ実行"
    , startNow = "このタスクを今すぐ開始"
    , deleteThisTask = "このタスクを削除"
    , generalTab = "全般"
    , processingTab = "処理中"
    , additionalFilterTab = "追加フィルタ"
    , postProcessingTab = "後処理"
    , metadataTab = "メタデータ"
    , scheduleTab = "スケジュール"
    , processingTabInfo = "これらの設定は、メールサーバーからどのメールを取得するかを定義します。"
    , additionalFilterTabInfo = "これらのフィルターは、インポートするメールを選択するために、メールボックスから取得されたメールに適用されます。"
    , postProcessingTabInfo = "これはダウンロードされたメールの処理内容を定義します。"
    , metadataTabInfo = "このタスクで作成されるすべてのアイテムに付与するメタデータを定義します。"
    , scheduleTabInfo = "メールのインポート時間を定義します。"
    , selectConnection = "接続を選択..."
    , enableDisable = "このタスクを有効または無効にします。"
    , mailbox = "メールボックス"
    , summary = "概要"
    , summaryInfo = "表示用の人間が読める名前"
    , connectionInfo = "メール取得に使用するIMAP接続です。"
    , folders = "フォルダ"
    , foldersInfo = "メールを検索するフォルダ。"
    , receivedHoursInfo = "`now - receivedHours` より新しいメールを選択"
    , receivedHoursLabel = "受信からの時間"
    , fileFilter = "ファイルフィルター"
    , fileFilterInfo =
        "添付ファイルをフィルタリングするためのファイルグロブを指定してください。例：pdfファイルのみを抽出する場合： "
            ++ "`*.pdf`。メール本文を含める場合は、htmlファイルまたは "
            ++ "`mail.html`です。ワイルドカードは次のようにORで結合できます： "
            ++ "`*.pdf|mail.html`を許可します。ファイルフィルタを指定しない場合のデフォルトは "
            ++ "すべてを含む `*` "
    , subjectFilter = "件名フィルタ"
    , subjectFilterInfo =
        "件名でメールをフィルタリングするためのファイルグロブを指定します。例: "
            ++ "`*Scanned Document*`です。ファイルフィルタを指定しない場合のデフォルトはすべてを含む `*` です。"
    , postProcessingLabel = "取得したすべてのメールに後処理を適用します。"
    , postProcessingInfo =
        "メールは取得されたが「追加フィルター」によりインポートされなかった場合、このフラグを "
            ++ "これらをターゲットフォルダに移動するか削除するか（ここで定義された内容を） "
            ++ "制御します。チェックを外している場合、インポートされたメールのみ "
            ++ "が後処理され、それ以外は元の場所に残ります。"
    , targetFolder = "対象フォルダ"
    , targetFolderInfo = "メールをこのフォルダに移動します。"
    , deleteMailLabel = "インポートしたメールを削除"
    , deleteMailInfo =
        "Docspellによって取得されたすべてのメールを削除するかどうか。これは…にのみ適用されます。 "
            ++ "*対象フォルダ*が設定されていません。"
    , itemDirection = "アイテム方向"
    , automatic = "自動"
    , itemDirectionInfo =
        "項目の方向を設定します。すべてのメールが受信のみ、または "
            ++ "送信時については、ここで設定できます。それ以外の場合は、内容から推測されます。 "
            ++ "送信者と受信者の両方で。"
    , itemFolder = "アイテムフォルダ"
    , itemFolderInfo = "このメールボックスのすべてのアイテムを選択したフォルダに移動"
    , tagsInfo = "アイテムに適用するタグを選択してください。"
    , documentLanguage = "言語"
    , documentLanguageInfo =
        "テキスト抽出およびテキスト分析に使用されます。この "
            ++ "ここで指定されない場合は、組織のデフォルト言語が使用されます。"
    , scanRecursivelyInfo = "指定されたフォルダのサブフォルダ内もスキャンします。"
    , scanRecursivelyLabel = "フォルダを再帰的にスキャン"
    , schedule = "スケジュール"
    , scheduleClickForHelp = "ヘルプはこちらをクリック"
    , scheduleInfo =
        "このタスクを実行する頻度と時間を指定します。 "
            ++ "英語の3文字の曜日を使用します。単一の値、または "
            ++ "リスト（例：1,2,3）、範囲（例：1..3）、または「*」（すべてを意味する） "
            ++ "各パートに対して許可されます。"
    , connectionMissing = "E-Mail接続が設定されていません。E-Mail設定から追加してください。"
    , noProcessingFolders = "処理対象のフォルダが指定されていません。"
    , invalidCalEvent = "カレンダーイベントが無効です。"
    , attachmentsOnlyLabel = "メールの添付ファイルのみをインポート"
    , attachmentsOnlyInfo = "メール本文を破棄し、添付ファイルのみをインポートします。"
    , save = "保存"
    , saveNewTitle = "新しいタスクを保存"
    , updateTitle = "タスクを更新する"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , calEventInput = Messages.Comp.CalEventInput.pt tz
    , httpError = Messages.Comp.HttpError.pt
    , tagDropdown = Messages.Comp.TagDropdown.pt
    , reallyDeleteTask = "Deseja realmente excluir esta tarefa de varredura da caixa de e-mail?"
    , startOnce = "Iniciar uma vez"
    , startNow = "Iniciar esta tarefa agora"
    , deleteThisTask = "Excluir esta tarefa"
    , generalTab = "Geral"
    , processingTab = "Processamento"
    , additionalFilterTab = "Filtro adicional"
    , postProcessingTab = "Pós-processamento"
    , metadataTab = "Metadados"
    , scheduleTab = "Agendamento"
    , processingTabInfo = "Estas configurações definem quais e-mails são buscados do servidor de e-mail."
    , additionalFilterTabInfo = "Estes filtros são aplicados aos e-mails buscados da caixa de correio para selecionar os que devem ser importados."
    , postProcessingTabInfo = "Isto define o que acontece com os e-mails que foram baixados."
    , metadataTabInfo = "Defina os metadados que devem ser vinculados a todos os itens criados por esta tarefa."
    , scheduleTabInfo = "Defina quando os e-mails devem ser importados."
    , selectConnection = "Selecionar conexão..."
    , enableDisable = "Ativar ou desativar esta tarefa."
    , mailbox = "Caixa de correio"
    , summary = "Resumo"
    , summaryInfo = "Um nome legível, apenas para exibição"
    , connectionInfo = "A conexão IMAP a ser usada para buscar e-mails."
    , folders = "Pastas"
    , foldersInfo = "As pastas onde procurar e-mails."
    , receivedHoursInfo = "Selecionar e-mails mais recentes que `now - receivedHours`"
    , receivedHoursLabel = "Recebidos nas últimas horas"
    , fileFilter = "Filtro de arquivo"
    , fileFilterInfo =
        "Especifique um padrão glob de arquivo para filtrar anexos. Por exemplo, para extrair apenas arquivos pdf: "
            ++ "`*.pdf`. Se desejar incluir o corpo do e-mail, permita arquivos html ou "
            ++ "`mail.html`. Padrões glob podem ser combinados com OR, assim: "
            ++ "`*.pdf|mail.html`. Sem filtro de arquivo, o padrão é "
            ++ "`*`, que inclui tudo."
    , subjectFilter = "Filtro de assunto"
    , subjectFilterInfo =
        "Especifique um padrão glob para filtrar e-mails por assunto. Por exemplo: "
            ++ "`*Scanned Document*`. Sem filtro definido, o padrão é `*`, que inclui tudo."
    , postProcessingLabel = "Aplicar pós-processamento a todos os e-mails obtidos."
    , postProcessingInfo =
        "Quando e-mails são obtidos mas não importados devido aos 'Filtros adicionais', esta opção pode "
            ++ "controlar se, ainda assim, eles devem ser movidos para uma pasta de destino ou excluídos "
            ++ "(o que estiver definido aqui). Se desmarcado, apenas os e-mails importados "
            ++ "são pós-processados; os demais permanecem onde estão."
    , targetFolder = "Pasta de destino"
    , targetFolderInfo = "Mover e-mails para esta pasta."
    , deleteMailLabel = "Excluir e-mails importados"
    , deleteMailInfo =
        "Se todos os e-mails obtidos pelo docspell devem ser excluídos. Isso se aplica apenas se "
            ++ "a *pasta de destino* não estiver definida."
    , itemDirection = "Direção do item"
    , automatic = "Automático"
    , itemDirectionInfo =
        "Define a direção para um item. Se você sabe que todos os e-mails são de entrada ou "
            ++ "de saída, você pode definir isso aqui. Caso contrário, a direção será deduzida "
            ++ "observando o remetente e o destinatário."
    , itemFolder = "Pasta do item"
    , itemFolderInfo = "Colocar todos os itens desta caixa postal na pasta selecionada"
    , tagsInfo = "Escolha as etiquetas que devem ser aplicadas aos itens."
    , documentLanguage = "Idioma"
    , documentLanguageInfo =
        "Usado para extração e análise de texto. O "
            ++ "idioma padrão do coletivo será usado se não for especificado aqui."
    , scanRecursivelyInfo = "Escanear também as subpastas das pastas informadas em busca de e-mails."
    , scanRecursivelyLabel = "Varrer pastas recursivamente"
    , schedule = "Agendamento"
    , scheduleClickForHelp = "Clique aqui para obter ajuda"
    , scheduleInfo =
        "Especifique com que frequência e quando esta tarefa deve ser executada. "
            ++ "Use as 3 letras iniciais dos dias da semana em inglês. É permitido usar um único valor, "
            ++ "uma lista (ex: 1,2,3), um intervalo (ex: 1..3) ou um '*' (significando todos) "
            ++ "para cada parte."
    , connectionMissing = "Nenhuma conexão de e-mail configurada. Vá para Configurações de e-mail para adicionar uma."
    , noProcessingFolders = "Nenhuma pasta de processamento informada."
    , invalidCalEvent = "O evento de calendário não é válido."
    , attachmentsOnlyLabel = "Importar apenas anexos de e-mail"
    , attachmentsOnlyInfo = "Descarta o corpo do e-mail e importa apenas os anexos."
    , save = "Salvar"
    , saveNewTitle = "Salvar nova tarefa"
    , updateTitle = "Atualizar tarefa"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , calEventInput = Messages.Comp.CalEventInput.zh tz
    , httpError = Messages.Comp.HttpError.zh
    , tagDropdown = Messages.Comp.TagDropdown.zh
    , reallyDeleteTask = "確定要刪除此掃描信箱任務嗎？"
    , startOnce = "立即執行一次"
    , startNow = "立即開始此任務"
    , deleteThisTask = "刪除此任務"
    , generalTab = "一般"
    , processingTab = "處理"
    , additionalFilterTab = "額外篩選"
    , postProcessingTab = "後續處理"
    , metadataTab = "中繼資料"
    , scheduleTab = "排程"
    , processingTabInfo = "這些設定定義要從郵件伺服器擷取哪些郵件。"
    , additionalFilterTabInfo = "這些篩選條件會套用到已從信箱擷取的郵件，以選取應匯入的郵件。"
    , postProcessingTabInfo = "這定義已下載郵件的後續處理方式。"
    , metadataTabInfo = "定義要附加到此任務所建立所有文件的中繼資料。"
    , scheduleTabInfo = "定義匯入郵件的時間。"
    , selectConnection = "選擇連線…"
    , enableDisable = "啟用或停用此任務。"
    , mailbox = "信箱"
    , summary = "摘要"
    , summaryInfo = "易讀的名稱，僅供顯示"
    , connectionInfo = "擷取郵件時使用的 IMAP 連線。"
    , folders = "資料夾"
    , foldersInfo = "要尋找郵件的資料夾。"
    , receivedHoursInfo = "選取晚於 `now - receivedHours` 的郵件"
    , receivedHoursLabel = "接收時間（小時內）"
    , fileFilter = "檔案篩選"
    , fileFilterInfo =
        "指定檔案 glob 以篩選附件。例如，僅擷取 PDF 檔案："
            ++ "`*.pdf`。若要包含郵件內文，請允許 HTML 檔案或"
            ++ "`mail.html`。Glob 可透過 OR 組合，例如："
            ++ "`*.pdf|mail.html`。未設定檔案篩選時，預設為"
            ++ "`*`，包含全部檔案"
    , subjectFilter = "主旨篩選"
    , subjectFilterInfo =
        "指定檔案 glob 以依主旨篩選郵件。例如："
            ++ "`*Scanned Document*`。未設定檔案篩選時，預設為 `*`，包含全部郵件。"
    , postProcessingLabel = "對所有擷取的郵件套用後續處理。"
    , postProcessingInfo =
        "當郵件已擷取但因「額外篩選」而未匯入時，此選項可"
            ++ "控制是否仍將它們移至目標資料夾或刪除（依此處"
            ++ "定義而定）。若未勾選，僅已匯入的郵件會進行後續處理，"
            ++ "其他郵件則維持原狀。"
    , targetFolder = "目標資料夾"
    , targetFolderInfo = "將郵件移至此資料夾。"
    , deleteMailLabel = "刪除已匯入的郵件"
    , deleteMailInfo =
        "是否刪除 Docspell 擷取的所有郵件。僅在未設定"
            ++ "*目標資料夾*時適用。"
    , itemDirection = "文件方向"
    , automatic = "自動"
    , itemDirectionInfo =
        "設定文件的方向。若您知道所有郵件皆為收件或"
            ++ "寄件，可在此設定。否則系統會依寄件者與"
            ++ "收件者進行推測。"
    , itemFolder = "文件資料夾"
    , itemFolderInfo = "將此信箱的所有文件放入所選資料夾"
    , tagsInfo = "選擇要套用到文件的標籤。"
    , documentLanguage = "語言"
    , documentLanguageInfo =
        "用於文字擷取與文字分析。若未在此指定，"
            ++ "將使用群組的預設語言。"
    , scanRecursivelyInfo = "同時掃描指定資料夾的子資料夾中的電子郵件。"
    , scanRecursivelyLabel = "遞迴掃描資料夾"
    , schedule = "排程"
    , scheduleClickForHelp = "點擊這裡查看說明"
    , scheduleInfo =
        "指定此任務的執行頻率與時間。"
            ++ "星期請使用英文 3 字母縮寫。每個部分可填單一值、"
            ++ "清單（例如 1,2,3）、範圍（例如 1..3）或 '*'（表示全部），"
            ++ "皆可接受。"
    , connectionMissing = "尚未設定電子郵件連線。請前往電子郵件設定新增。"
    , noProcessingFolders = "未提供處理資料夾。"
    , invalidCalEvent = "行事曆事件無效。"
    , attachmentsOnlyLabel = "僅匯入電子郵件附件"
    , attachmentsOnlyInfo = "捨棄電子郵件內文，僅匯入附件。"
    , save = "儲存"
    , saveNewTitle = "儲存新任務"
    , updateTitle = "更新任務"
    }
