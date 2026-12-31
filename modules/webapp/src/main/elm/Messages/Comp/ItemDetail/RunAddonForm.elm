{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ItemDetail.RunAddonForm exposing (Texts, de, fr
    , ja, gb, pt, zh)

import Messages.Basics


type alias Texts =
    { basics : Messages.Basics.Texts
    , runAddon : String
    , addonRunConfig : String
    , runAddonTitle : String
    }


gb : Texts
gb =
    { basics = Messages.Basics.gb
    , runAddon = "Run an addon"
    , addonRunConfig = "Addon run configuration"
    , runAddonTitle = "Run the selected addon on this item."
    }


de : Texts
de =
    { basics = Messages.Basics.de
    , runAddon = "Addon ausführen"
    , addonRunConfig = "Addon Konfiguration"
    , runAddonTitle = "Run the selected addon on this item."
    }



-- TODO: translate-fr


fr : Texts
fr =
    { basics = Messages.Basics.fr
    , runAddon = "Run an addon"
    , addonRunConfig = "Addon run configuration"
    , runAddonTitle = "Run the selected addon on this item."
    }


ja : Texts
ja =
    { basics = Messages.Basics.ja
    , runAddon = "アドオンを実行"
    , addonRunConfig = "アドオン実行設定"
    , runAddonTitle = "このアイテムに選択したアドオンを実行します。"
    }


pt : Texts
pt =
    { basics = Messages.Basics.pt
    , runAddon = "Executar um addon"
    , addonRunConfig = "Configuração de execução do addon"
    , runAddonTitle = "Executar o addon selecionado neste item."
    }


zh : Texts
zh =
    { basics = Messages.Basics.zh
    , runAddon = "執行附加元件"
    , addonRunConfig = "附加元件執行設定"
    , runAddonTitle = "在此文件上執行所選的附加元件。"
    }
