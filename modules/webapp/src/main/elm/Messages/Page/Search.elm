{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Page.Search exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Messages.Basics
import Messages.Comp.BookmarkQueryManage
import Messages.Comp.DownloadAll
import Messages.Comp.ItemCardList
import Messages.Comp.ItemMerge
import Messages.Comp.PublishItems
import Messages.Comp.SearchStatsView
import Messages.Page.SearchSideMenu


type alias Texts =
    { basics : Messages.Basics.Texts
    , itemCardList : Messages.Comp.ItemCardList.Texts
    , searchStatsView : Messages.Comp.SearchStatsView.Texts
    , sideMenu : Messages.Page.SearchSideMenu.Texts
    , itemMerge : Messages.Comp.ItemMerge.Texts
    , publishItems : Messages.Comp.PublishItems.Texts
    , bookmarkManage : Messages.Comp.BookmarkQueryManage.Texts
    , downloadAllComp : Messages.Comp.DownloadAll.Texts
    , contentSearch : String
    , searchInNames : String
    , selectModeTitle : String
    , fullHeightPreviewTitle : String
    , fullWidthPreviewTitle : String
    , powerSearchPlaceholder : String
    , reallyReprocessQuestion : String
    , reallyDeleteQuestion : String
    , reallyRestoreQuestion : String
    , editSelectedItems : Int -> String
    , reprocessSelectedItems : Int -> String
    , deleteSelectedItems : Int -> String
    , undeleteSelectedItems : Int -> String
    , selectAllVisible : String
    , selectNone : String
    , resetSearchForm : String
    , exitSelectMode : String
    , mergeItemsTitle : Int -> String
    , publishItemsTitle : Int -> String
    , publishCurrentQueryTitle : String
    , shareResults : String
    , nothingSelectedToShare : String
    , loadMore : String
    , thatsAll : String
    , showItemGroups : String
    , listView : String
    , tileView : String
    , expandCollapseRows : String
    , bookmarkQuery : String
    , nothingToBookmark : String
    , submitMerge : String
    , mergeInfoText : String
    , mergeDeleteWarn : String
    , submitMergeTitle : String
    , cancelMergeTitle : String
    , mergeSuccessful : String
    , mergeInProcess : String
    , mergeHeader : String
    , linkItemsTitle : Int -> String
    , linkItemsMessage : String
    , submitLinkItems : String
    , submitLinkItemsTitle : String
    , cancelLinkItemsTitle : String
    , linkItemsSuccessful : String
    , linkItemsInProcess : String
    , linkItemsHeader : String
    , downloadAll : String
    , downloadAllQueryNeeded : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , itemCardList = Messages.Comp.ItemCardList.gb tz
    , searchStatsView = Messages.Comp.SearchStatsView.gb
    , sideMenu = Messages.Page.SearchSideMenu.gb
    , itemMerge = Messages.Comp.ItemMerge.gb tz
    , publishItems = Messages.Comp.PublishItems.gb tz
    , bookmarkManage = Messages.Comp.BookmarkQueryManage.gb
    , downloadAllComp = Messages.Comp.DownloadAll.gb
    , contentSearch = "Content search…"
    , searchInNames = "Search in names…"
    , selectModeTitle = "Select Mode"
    , fullHeightPreviewTitle = "Full height preview"
    , fullWidthPreviewTitle = "Full width preview"
    , powerSearchPlaceholder = "Search query …"
    , reallyReprocessQuestion = "Really reprocess all selected items? Metadata of unconfirmed items may change."
    , reallyDeleteQuestion = "Really delete all selected items?"
    , reallyRestoreQuestion = "Really restore all selected items?"
    , editSelectedItems = \n -> "Edit " ++ String.fromInt n ++ " selected items"
    , reprocessSelectedItems = \n -> "Reprocess " ++ String.fromInt n ++ " selected items"
    , deleteSelectedItems = \n -> "Delete " ++ String.fromInt n ++ " selected items"
    , undeleteSelectedItems = \n -> "Restore " ++ String.fromInt n ++ " selected items"
    , selectAllVisible = "Select all visible"
    , selectNone = "Select none"
    , resetSearchForm = "Reset search form"
    , exitSelectMode = "Exit Select Mode"
    , mergeItemsTitle = \n -> "Merge " ++ String.fromInt n ++ " selected items"
    , publishItemsTitle = \n -> "Publish " ++ String.fromInt n ++ " selected items"
    , publishCurrentQueryTitle = "Publish current results"
    , shareResults = "Share Results"
    , nothingSelectedToShare = "Sharing everything doesn't work. You need to apply some criteria."
    , loadMore = "Load more…"
    , thatsAll = "That's all"
    , showItemGroups = "Group by month"
    , listView = "List view"
    , tileView = "Tile view"
    , expandCollapseRows = "Expand/Collapse all"
    , bookmarkQuery = "Bookmark query"
    , nothingToBookmark = "Nothing selected to bookmark"
    , submitMerge = "Merge"
    , mergeInfoText = "When merging items the first item in the list acts as the target. Every other items metadata is copied into the target item. If the property is a single value (like correspondent), it is only set if not already present. Tags, custom fields and attachments are added. The items can be reordered using drag&drop."
    , mergeDeleteWarn = "Note that all items but the first one is deleted after a successful merge!"
    , submitMergeTitle = "Merge the documents now"
    , cancelMergeTitle = "Back to select view"
    , mergeSuccessful = "Items merged successfully"
    , mergeInProcess = "Items are merged …"
    , linkItemsTitle = \n -> "Link " ++ String.fromInt n ++ " items"
    , linkItemsMessage = "There must be at least 2 items in the list. The first is the target item and all remaining are added to its related items list."
    , submitLinkItems = "Link"
    , submitLinkItemsTitle = ""
    , cancelLinkItemsTitle = ""
    , linkItemsSuccessful = "Linking items successful"
    , linkItemsInProcess = "Linking items ..."
    , mergeHeader = "Merge Items"
    , linkItemsHeader = "Link Items"
    , downloadAll = "Download all"
    , downloadAllQueryNeeded = "Apply a criteria to reduce what to download."
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , itemCardList = Messages.Comp.ItemCardList.de tz
    , searchStatsView = Messages.Comp.SearchStatsView.de
    , sideMenu = Messages.Page.SearchSideMenu.de
    , itemMerge = Messages.Comp.ItemMerge.de tz
    , publishItems = Messages.Comp.PublishItems.de tz
    , bookmarkManage = Messages.Comp.BookmarkQueryManage.de
    , downloadAllComp = Messages.Comp.DownloadAll.de
    , contentSearch = "Volltextsuche…"
    , searchInNames = "Suche in Namen…"
    , selectModeTitle = "Auswahlmodus"
    , fullHeightPreviewTitle = "Vorschau in voller Höhe"
    , fullWidthPreviewTitle = "Vorschau in voller Breite"
    , powerSearchPlaceholder = "Suchanfrage…"
    , reallyReprocessQuestion = "Wirklich die gewählten Dokumente neu verarbeiten? Die Metadaten von nicht bestätigten Dokumenten können sich dabei ändern."
    , reallyDeleteQuestion = "Wirklich alle gewählten Dokumente löschen?"
    , reallyRestoreQuestion = "Wirklich alle gewählten Dokumente wiederherstellen?"
    , editSelectedItems = \n -> "Ändere " ++ String.fromInt n ++ " gewählte Dokumente"
    , reprocessSelectedItems = \n -> "Erneute Verarbeitung von " ++ String.fromInt n ++ " gewählten Dokumenten"
    , deleteSelectedItems = \n -> "Lösche " ++ String.fromInt n ++ " gewählte Dokumente"
    , undeleteSelectedItems = \n -> "Stelle " ++ String.fromInt n ++ " gewählte Dokumente wieder her"
    , selectAllVisible = "Wähle alle Dokumente in der Liste"
    , selectNone = "Wähle alle Dokumente ab"
    , resetSearchForm = "Suchformular zurücksetzen"
    , exitSelectMode = "Auswahlmodus verlassen"
    , mergeItemsTitle = \n -> String.fromInt n ++ " gewählte Dokumente zusammenführen"
    , publishItemsTitle = \n -> String.fromInt n ++ " gewählte Dokumente publizieren"
    , publishCurrentQueryTitle = "Aktuelle Ansicht publizieren"
    , shareResults = "Ergebnisse teilen"
    , nothingSelectedToShare = "Alles kann nicht geteilt werden; es muss etwas gesucht werden."
    , loadMore = "Mehr laden…"
    , thatsAll = "Mehr gibt es nicht"
    , showItemGroups = "nach Monat gruppieren"
    , listView = "Listenansicht"
    , tileView = "Kachelansicht"
    , expandCollapseRows = "Alle ein-/ausklappen"
    , bookmarkQuery = "Abfrage merken"
    , nothingToBookmark = "Keine Abfrage vorhanden"
    , submitMerge = "Zusammenführen"
    , mergeInfoText = "Beim Zusammenführen der Dokumente, wird das erste in der Liste als Zieldokument verwendet. Die Metadaten der anderen Dokumente werden der Reihe nach auf des Zieldokument geschrieben. Metadaten die nur einen Wert haben, werden nur gesetzt falls noch kein Wert existiert. Tags, Benutzerfelder und Anhänge werden zu dem Zieldokument hinzugefügt. Die Einträge können mit Drag&Drop umgeordnet werden."
    , mergeDeleteWarn = "Bitte beachte, dass nach erfolgreicher Zusammenführung alle anderen Dokumente gelöscht werden!"
    , submitMergeTitle = "Dokumente jetzt zusammenführen"
    , cancelMergeTitle = "Zurück zur Auswahl"
    , mergeSuccessful = "Die Dokumente wurden erfolgreich zusammengeführt."
    , mergeInProcess = "Dokumente werden zusammengeführt…"
    , linkItemsTitle = \n -> String.fromInt n ++ " Dokumente verknüpfen"
    , linkItemsMessage = "Die Liste muss mindestens 2 Dokumente haben. Das erste Dokument erhält alle folgenden als verknüpfte Dokumente."
    , submitLinkItems = "Verknüpfen"
    , submitLinkItemsTitle = ""
    , cancelLinkItemsTitle = ""
    , linkItemsSuccessful = "Das Verknüpfen war erfolgreich"
    , linkItemsInProcess = "Dokumente werden verknüpft ..."
    , mergeHeader = "Dokumente zusammenführen"
    , linkItemsHeader = "Dokument verknüpfen"
    , downloadAll = "Alle herunterladen"
    , downloadAllQueryNeeded = "Alles kann nicht heruntergeladen werden, es muss etwas gesucht werden."
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , itemCardList = Messages.Comp.ItemCardList.fr tz
    , searchStatsView = Messages.Comp.SearchStatsView.fr
    , sideMenu = Messages.Page.SearchSideMenu.fr
    , itemMerge = Messages.Comp.ItemMerge.fr tz
    , publishItems = Messages.Comp.PublishItems.fr tz
    , bookmarkManage = Messages.Comp.BookmarkQueryManage.fr
    , downloadAllComp = Messages.Comp.DownloadAll.fr
    , contentSearch = "Recherche..."
    , searchInNames = "Recherche par nom..."
    , selectModeTitle = "Select Mode"
    , fullHeightPreviewTitle = "Aperçu pleine hauteur   "
    , fullWidthPreviewTitle = "Aperçu pleine largeur"
    , powerSearchPlaceholder = "Requête..."
    , reallyReprocessQuestion = "Confirmer le retraitement de tous les documents sélectionnés? Les métadonnées des documents non validées pourront changer."
    , reallyDeleteQuestion = "Confirmer la suppression de tous les documents sélectionnés ?"
    , reallyRestoreQuestion = "Restorer tous les documents sélectionnés ?"
    , editSelectedItems = \n -> "Éditer " ++ String.fromInt n ++ " documents sélectionnés"
    , reprocessSelectedItems = \n -> "Retraiter " ++ String.fromInt n ++ " documents sélectionnés"
    , deleteSelectedItems = \n -> "Supprimer " ++ String.fromInt n ++ " documents sélectionnés"
    , undeleteSelectedItems = \n -> "Restorer " ++ String.fromInt n ++ " documents sélectionnés"
    , selectAllVisible = "Sélectionner tous les visible"
    , selectNone = "Sélectionner aucun"
    , resetSearchForm = "Réinitialiser le formulaire de recherche"
    , exitSelectMode = "Quitter le mode sélection"
    , mergeItemsTitle = \n -> "Fusionner " ++ String.fromInt n ++ " documents sélectionnés"
    , publishItemsTitle = \n -> "Publier " ++ String.fromInt n ++ " documents sélectionnés"
    , publishCurrentQueryTitle = "Publier les résultats en cours"
    , shareResults = "Partager les résultats"
    , nothingSelectedToShare = "Tout partager ne marche pas. Il faut donner des critères."
    , loadMore = "Charger plus..."
    , thatsAll = "C'est tout !"
    , showItemGroups = "Groupe par mois"
    , listView = "Vue en liste"
    , tileView = "Vue en tuile"
    , expandCollapseRows = "Étendre/Réduire tout"
    , bookmarkQuery = "Requête de favoris"
    , nothingToBookmark = "Rien n'est sélectionné en favori"
    , submitMerge = "Fusionner"
    , mergeInfoText = "Lors d'une fusion, le premier document sert de cible. Les métadonnées des autres documents sont ajoutées à la cible. Si la propriété est un valeur seule (comme correspondant), ceci est ajouté si pas déjà présent. Tags, champs personnalisés et pièces-jointes sont ajoutés. Les documents peuvent être réordonnés avec le glisser/déposer."
    , mergeDeleteWarn = "Veuillez noter que tous les documents sont supprimés après une fusion réussie !"
    , submitMergeTitle = "Lancer la fusion"
    , cancelMergeTitle = "Annuler la fusion"
    , mergeSuccessful = "Documents fusionnés avec succès"
    , mergeInProcess = "Fusion en cours ..."
    , linkItemsTitle = \n -> String.fromInt n ++ " Lier des documents"
    , linkItemsMessage = "La liste doit comporter au moins deux documents. Le premier document reçoit tous les documents suivants en tant que documents liés."
    , submitLinkItems = "Relier"
    , submitLinkItemsTitle = ""
    , cancelLinkItemsTitle = ""
    , linkItemsSuccessful = "L'association a été un succès"
    , linkItemsInProcess = "Relier en cours ..."
    , mergeHeader = "Fusionner des documents"
    , linkItemsHeader = "Lier des documents"
    , downloadAll = "Télécharger tout"
    , downloadAllQueryNeeded = "Tout ne peut pas être téléchargé, il faut chercher quelque chose."
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , itemCardList = Messages.Comp.ItemCardList.ja tz
    , searchStatsView = Messages.Comp.SearchStatsView.ja
    , sideMenu = Messages.Page.SearchSideMenu.ja
    , itemMerge = Messages.Comp.ItemMerge.ja tz
    , publishItems = Messages.Comp.PublishItems.ja tz
    , bookmarkManage = Messages.Comp.BookmarkQueryManage.ja
    , downloadAllComp = Messages.Comp.DownloadAll.ja
    , contentSearch = "内容検索…"
    , searchInNames = "名前から検索…"
    , selectModeTitle = "モードを選択"
    , fullHeightPreviewTitle = "全画面プレビュー"
    , fullWidthPreviewTitle = "横幅最大プレビュー"
    , powerSearchPlaceholder = "検索クエリ …"
    , reallyReprocessQuestion = "選択したすべてのアイテムを再処理しますか？未確認のアイテムのメタデータが変更される可能性があります。"
    , reallyDeleteQuestion = "選択したすべてのアイテムを本当に削除しますか？"
    , reallyRestoreQuestion = "選択したすべてのアイテムを本当に復元しますか？"
    , editSelectedItems = \n -> "編集 " ++ String.fromInt n ++ " 選択済みアイテム"
    , reprocessSelectedItems = \n -> "再処理 " ++ String.fromInt n ++ " 選択済みアイテム"
    , deleteSelectedItems = \n -> "削除 " ++ String.fromInt n ++ " 選択済みアイテム"
    , undeleteSelectedItems = \n -> "復元 " ++ String.fromInt n ++ " 選択済みアイテム"
    , selectAllVisible = "表示されているものをすべて選択"
    , selectNone = "なしを選択"
    , resetSearchForm = "検索フォームをリセット"
    , exitSelectMode = "選択モードを終了"
    , mergeItemsTitle = \n -> "マージ " ++ String.fromInt n ++ " 選択済みアイテム"
    , publishItemsTitle = \n -> "公開 " ++ String.fromInt n ++ " 選択済みアイテム"
    , publishCurrentQueryTitle = "現在の結果を公開"
    , shareResults = "共有結果"
    , nothingSelectedToShare = "すべてを共有することはできません。条件を指定してください。"
    , loadMore = "さらに読み込む…"
    , thatsAll = "以上です"
    , showItemGroups = "月ごとにグループ化"
    , listView = "リスト表示"
    , tileView = "タイル表示"
    , expandCollapseRows = "すべて展開/折りたたみ"
    , bookmarkQuery = "クエリをブックマーク"
    , nothingToBookmark = "ブックマークする項目が選択されていません"
    , submitMerge = "マージ"
    , mergeInfoText = "アイテムをマージする場合、リストの最初のアイテムがターゲットとなります。その他のすべてのアイテムのメタデータはターゲットアイテムにコピーされます。単一の値のプロパティ（対応者など）については、まだ設定されていない場合のみ上書きされます。タグ、カスタムフィールド、添付ファイルは追加されます。アイテムはドラッグ&ドロップで並べ替えることができます。"
    , mergeDeleteWarn = "マージに成功すると、最初の項目以外のすべてが削除されることに注意してください！"
    , submitMergeTitle = "今すぐドキュメントをマージします"
    , cancelMergeTitle = "ビュー選択に戻る"
    , mergeSuccessful = "アイテムを正常に統合しました"
    , mergeInProcess = "アイテムを統合中 …"
    , linkItemsTitle = \n -> "リンク " ++ String.fromInt n ++ " アイテム"
    , linkItemsMessage = "リストには少なくとも2つのアイテムが必要です。最初のものが対象アイテムとなり、残りのすべてがその関連アイテムリストに追加されます。"
    , submitLinkItems = "リンク"
    , submitLinkItemsTitle = ""
    , cancelLinkItemsTitle = ""
    , linkItemsSuccessful = "アイテムのリンクに成功しました"
    , linkItemsInProcess = "アイテムをリンク中 ..."
    , mergeHeader = "アイテムをマージ"
    , linkItemsHeader = "アイテムをリンク"
    , downloadAll = "すべてダウンロード"
    , downloadAllQueryNeeded = "ダウンロード対象を絞り込むための条件を適用します。"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , itemCardList = Messages.Comp.ItemCardList.pt tz
    , searchStatsView = Messages.Comp.SearchStatsView.pt
    , sideMenu = Messages.Page.SearchSideMenu.pt
    , itemMerge = Messages.Comp.ItemMerge.pt tz
    , publishItems = Messages.Comp.PublishItems.pt tz
    , bookmarkManage = Messages.Comp.BookmarkQueryManage.pt
    , downloadAllComp = Messages.Comp.DownloadAll.pt
    , contentSearch = "Pesquisar no conteúdo…"
    , searchInNames = "Pesquisar nos nomes…"
    , selectModeTitle = "Modo de seleção"
    , fullHeightPreviewTitle = "Pré-visualização em altura total"
    , fullWidthPreviewTitle = "Pré-visualização em largura total"
    , powerSearchPlaceholder = "Consulta de busca …"
    , reallyReprocessQuestion = "Deseja realmente reprocessar todos os itens selecionados? Os metadados de itens não confirmados podem mudar."
    , reallyDeleteQuestion = "Deseja realmente excluir todos os itens selecionados?"
    , reallyRestoreQuestion = "Deseja realmente restaurar todos os itens selecionados?"
    , editSelectedItems = \n -> "Editar " ++ String.fromInt n ++ " itens selecionados"
    , reprocessSelectedItems = \n -> "Reprocessar " ++ String.fromInt n ++ " itens selecionados"
    , deleteSelectedItems = \n -> "Deletar " ++ String.fromInt n ++ " itens selecionados"
    , undeleteSelectedItems = \n -> "Restaurar " ++ String.fromInt n ++ " itens selecionados"
    , selectAllVisible = "Selecionar todos os visíveis"
    , selectNone = "Desmarcar todos"
    , resetSearchForm = "Redefinir formulário de busca"
    , exitSelectMode = "Sair do modo de seleção"
    , mergeItemsTitle = \n -> "Mesclar " ++ String.fromInt n ++ " itens selecionados"
    , publishItemsTitle = \n -> "Publicar " ++ String.fromInt n ++ " itens selecionados"
    , publishCurrentQueryTitle = "Publicar resultados atuais"
    , shareResults = "Compartilhar resultados"
    , nothingSelectedToShare = "Não é possível compartilhar tudo. Você precisa aplicar alguns critérios."
    , loadMore = "Carregar mais…"
    , thatsAll = "Isso é tudo"
    , showItemGroups = "Agrupar por mês"
    , listView = "Visualização em lista"
    , tileView = "Visualização em blocos"
    , expandCollapseRows = "Expandir/Recolher tudo"
    , bookmarkQuery = "Salvar consulta nos favoritos"
    , nothingToBookmark = "Nada selecionado para salvar nos favoritos"
    , submitMerge = "Mesclar"
    , mergeInfoText = "Ao mesclar itens, o primeiro item da lista atua como destino. Os metadados de todos os outros itens são copiados para o item de destino. Se a propriedade for um valor único (como correspondente), ela só será definida se ainda não estiver presente. Etiquetas, campos personalizados e anexos são adicionados. Os itens podem ser reordenados usando arrastar e soltar."
    , mergeDeleteWarn = "Observe que todos os itens, exceto o primeiro, serão excluídos após uma mesclagem bem-sucedida!"
    , submitMergeTitle = "Mesclar os documentos agora"
    , cancelMergeTitle = "Voltar para a visualização de seleção"
    , mergeSuccessful = "Itens mesclados com sucesso"
    , mergeInProcess = "Mesclando itens…"
    , linkItemsTitle = \n -> "Link " ++ String.fromInt n ++ " items"
    , linkItemsMessage = "A lista precisa ter pelo menos 2 itens. O primeiro será o item de destino e todos os demais serão adicionados à sua lista de itens relacionados."
    , submitLinkItems = "Vincular"
    , submitLinkItemsTitle = "Vincular itens agora"
    , cancelLinkItemsTitle = "Voltar para a visualização de seleção"
    , linkItemsSuccessful = "Itens vinculados com sucesso"
    , linkItemsInProcess = "Vinculando itens..."
    , mergeHeader = "Mesclar itens"
    , linkItemsHeader = "Vincular itens"
    , downloadAll = "Baixar tudo"
    , downloadAllQueryNeeded = "Aplique um critério para reduzir o que baixar."
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , itemCardList = Messages.Comp.ItemCardList.zh tz
    , searchStatsView = Messages.Comp.SearchStatsView.zh
    , sideMenu = Messages.Page.SearchSideMenu.zh
    , itemMerge = Messages.Comp.ItemMerge.zh tz
    , publishItems = Messages.Comp.PublishItems.zh tz
    , bookmarkManage = Messages.Comp.BookmarkQueryManage.zh
    , downloadAllComp = Messages.Comp.DownloadAll.zh
    , contentSearch = "內容搜尋…"
    , searchInNames = "依名稱搜尋…"
    , selectModeTitle = "選取模式"
    , fullHeightPreviewTitle = "全高預覽"
    , fullWidthPreviewTitle = "全寬預覽"
    , powerSearchPlaceholder = "搜尋查詢 …"
    , reallyReprocessQuestion = "確定要重新處理所有已選文件嗎？未確認文件的中繼資料可能會變更。"
    , reallyDeleteQuestion = "確定要刪除所有已選文件嗎？"
    , reallyRestoreQuestion = "確定要還原所有已選文件嗎？"
    , editSelectedItems = \n -> "編輯 " ++ String.fromInt n ++ " 份已選文件"
    , reprocessSelectedItems = \n -> "重新處理 " ++ String.fromInt n ++ " 份已選文件"
    , deleteSelectedItems = \n -> "刪除 " ++ String.fromInt n ++ " 份已選文件"
    , undeleteSelectedItems = \n -> "還原 " ++ String.fromInt n ++ " 份已選文件"
    , selectAllVisible = "選取所有可見項目"
    , selectNone = "取消全選"
    , resetSearchForm = "重設搜尋表單"
    , exitSelectMode = "離開選取模式"
    , mergeItemsTitle = \n -> "合併 " ++ String.fromInt n ++ " 份已選文件"
    , publishItemsTitle = \n -> "發布 " ++ String.fromInt n ++ " 份已選文件"
    , publishCurrentQueryTitle = "發布目前結果"
    , shareResults = "分享結果"
    , nothingSelectedToShare = "無法分享全部內容，您需要套用一些條件。"
    , loadMore = "載入更多…"
    , thatsAll = "已顯示全部"
    , showItemGroups = "依月份分組"
    , listView = "清單檢視"
    , tileView = "圖磚檢視"
    , expandCollapseRows = "展開／收合全部"
    , bookmarkQuery = "將查詢加入書籤"
    , nothingToBookmark = "未選取任何項目可加入書籤"
    , submitMerge = "合併"
    , mergeInfoText = "合併文件時，清單中的第一份文件為目標文件。其他文件的中繼資料會複製到目標文件。若屬性為單一值（例如往來對象），僅在目標尚未設定時才會寫入。標籤、自訂欄位與附件會被加入。文件可透過拖放重新排序。"
    , mergeDeleteWarn = "請注意，合併成功後，除第一份外的所有文件都會被刪除！"
    , submitMergeTitle = "立即合併文件"
    , cancelMergeTitle = "返回選取檢視"
    , mergeSuccessful = "文件合併成功"
    , mergeInProcess = "正在合併文件 …"
    , linkItemsTitle = \n -> "連結 " ++ String.fromInt n ++ " 份文件"
    , linkItemsMessage = "清單中至少需要 2 份文件。第一份為目標文件，其餘文件會加入其相關文件清單。"
    , submitLinkItems = "連結"
    , submitLinkItemsTitle = ""
    , cancelLinkItemsTitle = ""
    , linkItemsSuccessful = "文件連結成功"
    , linkItemsInProcess = "正在連結文件 …"
    , mergeHeader = "合併文件"
    , linkItemsHeader = "連結文件"
    , downloadAll = "下載全部"
    , downloadAllQueryNeeded = "請套用條件以縮小下載範圍。"
    }
