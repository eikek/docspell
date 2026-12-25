{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.BoxEdit exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Messages.Basics
import Messages.Comp.BoxMessageEdit
import Messages.Comp.BoxQueryEdit
import Messages.Comp.BoxStatsEdit
import Messages.Comp.BoxUploadEdit
import Messages.Data.BoxContent


type alias Texts =
    { messageEdit : Messages.Comp.BoxMessageEdit.Texts
    , uploadEdit : Messages.Comp.BoxUploadEdit.Texts
    , queryEdit : Messages.Comp.BoxQueryEdit.Texts
    , statsEdit : Messages.Comp.BoxStatsEdit.Texts
    , boxContent : Messages.Data.BoxContent.Texts
    , basics : Messages.Basics.Texts
    , namePlaceholder : String
    , visible : String
    , decorations : String
    , colspan : String
    , contentProperties : String
    , reallyDeleteBox : String
    , moveToLeft : String
    , moveToRight : String
    , deleteBox : String
    }


gb : Texts
gb =
    { messageEdit = Messages.Comp.BoxMessageEdit.gb
    , uploadEdit = Messages.Comp.BoxUploadEdit.gb
    , queryEdit = Messages.Comp.BoxQueryEdit.gb
    , statsEdit = Messages.Comp.BoxStatsEdit.gb
    , boxContent = Messages.Data.BoxContent.gb
    , basics = Messages.Basics.gb
    , namePlaceholder = "Box name"
    , visible = "Visible"
    , decorations = "Box decorations"
    , colspan = "Column span"
    , contentProperties = "Content"
    , reallyDeleteBox = "Really delete this box?"
    , moveToLeft = "Move to left"
    , moveToRight = "Move to right"
    , deleteBox = "Delete box"
    }


de : Texts
de =
    { messageEdit = Messages.Comp.BoxMessageEdit.de
    , uploadEdit = Messages.Comp.BoxUploadEdit.de
    , queryEdit = Messages.Comp.BoxQueryEdit.de
    , statsEdit = Messages.Comp.BoxStatsEdit.de
    , boxContent = Messages.Data.BoxContent.de
    , basics = Messages.Basics.de
    , namePlaceholder = "Boxname"
    , visible = "Sichtbar"
    , decorations = "Kachel-Dekoration anzeigen"
    , colspan = "Spalten überspannen"
    , contentProperties = "Inhalt"
    , reallyDeleteBox = "Die Kachel wirklich entfernen?"
    , moveToLeft = "Nach links verschieben"
    , moveToRight = "Nach rechts verschieben"
    , deleteBox = "Kachel entfernen"
    }


fr : Texts
fr =
    { messageEdit = Messages.Comp.BoxMessageEdit.fr
    , uploadEdit = Messages.Comp.BoxUploadEdit.fr
    , queryEdit = Messages.Comp.BoxQueryEdit.fr
    , statsEdit = Messages.Comp.BoxStatsEdit.fr
    , boxContent = Messages.Data.BoxContent.fr
    , basics = Messages.Basics.fr
    , namePlaceholder = "Nom"
    , visible = "Visible"
    , decorations = "Décorations"
    , colspan = "Nombre de colonnes de large"
    , contentProperties = "Contenu"
    , reallyDeleteBox = "Confirmer la suppression de la boite ?"
    , moveToLeft = "Déplacer à gauche"
    , moveToRight = "Déplacer à droite"
    , deleteBox = "Supprimer la boite"
    }


ja : Texts
ja =
    { messageEdit = Messages.Comp.BoxMessageEdit.ja
    , uploadEdit = Messages.Comp.BoxUploadEdit.ja
    , queryEdit = Messages.Comp.BoxQueryEdit.ja
    , statsEdit = Messages.Comp.BoxStatsEdit.ja
    , boxContent = Messages.Data.BoxContent.ja
    , basics = Messages.Basics.ja
    , namePlaceholder = "ボックス名"
    , visible = "表示"
    , decorations = "ボックスの装飾"
    , colspan = "列の幅"
    , contentProperties = "コンテンツ"
    , reallyDeleteBox = "このボックスを本当に削除しますか？"
    , moveToLeft = "左へ移動"
    , moveToRight = "右へ移動"
    , deleteBox = "ボックスを削除"
    }


pt : Texts
pt =
    { messageEdit = Messages.Comp.BoxMessageEdit.pt
    , uploadEdit = Messages.Comp.BoxUploadEdit.pt
    , queryEdit = Messages.Comp.BoxQueryEdit.pt
    , statsEdit = Messages.Comp.BoxStatsEdit.pt
    , boxContent = Messages.Data.BoxContent.pt
    , basics = Messages.Basics.pt
    , namePlaceholder = "Nome da caixa"
    , visible = "Visível"
    , decorations = "Decorações da caixa"
    , colspan = "Extensão de colunas"
    , contentProperties = "Conteúdo"
    , reallyDeleteBox = "Realmente excluir esta caixa?"
    , moveToLeft = "Mover para a esquerda"
    , moveToRight = "Mover para a direita"
    , deleteBox = "Excluir caixa"
    }


zh : Texts
zh =
    { messageEdit = Messages.Comp.BoxMessageEdit.zh
    , uploadEdit = Messages.Comp.BoxUploadEdit.zh
    , queryEdit = Messages.Comp.BoxQueryEdit.zh
    , statsEdit = Messages.Comp.BoxStatsEdit.zh
    , boxContent = Messages.Data.BoxContent.zh
    , basics = Messages.Basics.zh
    , namePlaceholder = "區塊名稱"
    , visible = "可見"
    , decorations = "區塊裝飾"
    , colspan = "跨欄數"
    , contentProperties = "內容"
    , reallyDeleteBox = "確定要刪除此區塊嗎？"
    , moveToLeft = "向左移動"
    , moveToRight = "向右移動"
    , deleteBox = "刪除區塊"
    }
