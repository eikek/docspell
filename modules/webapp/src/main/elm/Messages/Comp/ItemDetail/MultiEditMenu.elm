{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemDetail.MultiEditMenu exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.Direction exposing (Direction)
import Messages.Basics
import Messages.Comp.CustomFieldMultiInput
import Messages.Comp.TagDropdown
import Messages.Data.Direction


type alias Texts =
    { basics : Messages.Basics.Texts
    , customFieldMultiInput : Messages.Comp.CustomFieldMultiInput.Texts
    , tagDropdown : Messages.Comp.TagDropdown.Texts
    , tagModeAddInfo : String
    , tagModeRemoveInfo : String
    , tagModeReplaceInfo : String
    , chooseDirection : String
    , confirmUnconfirm : String
    , confirm : String
    , unconfirm : String
    , changeTagMode : String
    , dueDateTab : String
    , direction : Direction -> String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , customFieldMultiInput = Messages.Comp.CustomFieldMultiInput.gb
    , tagDropdown = Messages.Comp.TagDropdown.gb
    , tagModeAddInfo = "Tags chosen here are *added* to all selected items."
    , tagModeRemoveInfo = "Tags chosen here are *removed* from all selected items."
    , tagModeReplaceInfo = "Tags chosen here *replace* those on selected items."
    , chooseDirection = "Choose a direction…"
    , confirmUnconfirm = "Confirm/Unconfirm metadata"
    , confirm = "Confirm"
    , unconfirm = "Unconfirm"
    , changeTagMode = "Change tag edit mode"
    , dueDateTab = "Due Date"
    , direction = Messages.Data.Direction.gb
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , customFieldMultiInput = Messages.Comp.CustomFieldMultiInput.de
    , tagDropdown = Messages.Comp.TagDropdown.de
    , tagModeAddInfo = "Tags werden zu gewählten Dokumenten *hinzugefügt*."
    , tagModeRemoveInfo = "Tags werden von gewählten Dokumenten *entfernt*."
    , tagModeReplaceInfo = "Tags *ersetzen* die der gewählten Dokumente."
    , chooseDirection = "Wähle eine Richtung…"
    , confirmUnconfirm = "Bestätige/Widerrufe Metadaten"
    , confirm = "Bestätige"
    , unconfirm = "Widerrufe Bestätigung"
    , changeTagMode = "Wechsel den Änderungsmodus für Tags"
    , dueDateTab = "Fälligkeitsdatum"
    , direction = Messages.Data.Direction.de
    }


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , customFieldMultiInput = Messages.Comp.CustomFieldMultiInput.fr
    , tagDropdown = Messages.Comp.TagDropdown.fr
    , tagModeAddInfo = "Les tags choisis ici sont *attribués* aux documents sélectionnés"
    , tagModeRemoveInfo = "Les tags choisis ici sont *supprimés* des documents sélectionnés"
    , tagModeReplaceInfo = "Les tags choisis ici *remplacent* ceux des documents sélectionnés"
    , chooseDirection = "Choisir un sens"
    , confirmUnconfirm = "Valider/Invalider les métadonnées"
    , confirm = "Valider"
    , unconfirm = "Invalider"
    , changeTagMode = "Changer le mode d'édition des tags"
    , dueDateTab = "Date d'échéance"
    , direction = Messages.Data.Direction.fr
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , customFieldMultiInput = Messages.Comp.CustomFieldMultiInput.ja
    , tagDropdown = Messages.Comp.TagDropdown.ja
    , tagModeAddInfo = "選択したすべてのアイテムに、ここで選んだタグが*追加*されます。"
    , tagModeRemoveInfo = "選択したすべてのアイテムから、ここで選んだタグが*削除*されます。"
    , tagModeReplaceInfo = "選択したアイテムのタグを、ここで選んだタグに*置き換えます*。"
    , chooseDirection = "方向を選択…"
    , confirmUnconfirm = "メタデータの確定/未確定"
    , confirm = "確定"
    , unconfirm = "未確定"
    , changeTagMode = "タグ編集モードの変更"
    , dueDateTab = "期限"
    , direction = Messages.Data.Direction.ja
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , customFieldMultiInput = Messages.Comp.CustomFieldMultiInput.pt
    , tagDropdown = Messages.Comp.TagDropdown.pt
    , tagModeAddInfo = "As etiquetas escolhidas aqui são *adicionadas* a todos os itens selecionados."
    , tagModeRemoveInfo = "As etiquetas escolhidas aqui são *removidas* de todos os itens selecionados."
    , tagModeReplaceInfo = "As etiquetas escolhidas aqui *substituem* as dos itens selecionados."
    , chooseDirection = "Escolha uma direção…"
    , confirmUnconfirm = "Confirmar/Desfazer confirmar metadados"
    , confirm = "Confirmar"
    , unconfirm = "Reverter"
    , changeTagMode = "Alterar modo de edição de etiquetas"
    , dueDateTab = "Data de vencimento"
    , direction = Messages.Data.Direction.pt
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , customFieldMultiInput = Messages.Comp.CustomFieldMultiInput.zh
    , tagDropdown = Messages.Comp.TagDropdown.zh
    , tagModeAddInfo = "此處選擇的標籤會*新增*到所有已選文件。"
    , tagModeRemoveInfo = "此處選擇的標籤會從所有已選文件*移除*。"
    , tagModeReplaceInfo = "此處選擇的標籤會*取代*已選文件原有的標籤。"
    , chooseDirection = "選擇方向…"
    , confirmUnconfirm = "確認／取消確認中繼資料"
    , confirm = "確認"
    , unconfirm = "取消確認"
    , changeTagMode = "變更標籤編輯模式"
    , dueDateTab = "到期日"
    , direction = Messages.Data.Direction.zh
    }
