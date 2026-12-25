{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Data.Color exposing
    ( de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.Color exposing (Color(..))


gb : Color -> String
gb color =
    case color of
        Red ->
            "Red"

        Orange ->
            "Orange"

        Yellow ->
            "Yellow"

        Olive ->
            "Olive"

        Green ->
            "Green"

        Teal ->
            "Teal"

        Blue ->
            "Blue"

        Violet ->
            "Violet"

        Purple ->
            "Purple"

        Pink ->
            "Pink"

        Brown ->
            "Brown"

        Grey ->
            "Grey"

        Black ->
            "Black"


de : Color -> String
de color =
    case color of
        Red ->
            "Rot"

        Orange ->
            "Orange"

        Yellow ->
            "Gelb"

        Olive ->
            "Olivgrün"

        Green ->
            "Grün"

        Teal ->
            "Blaugrün"

        Blue ->
            "Blau"

        Violet ->
            "Violett"

        Purple ->
            "Lila"

        Pink ->
            "Rosa"

        Brown ->
            "Braun"

        Grey ->
            "Grau"

        Black ->
            "Schwarz"


fr : Color -> String
fr color =
    case color of
        Red ->
            "Rouge"

        Orange ->
            "Orange"

        Yellow ->
            "Jaune"

        Olive ->
            "Olive"

        Green ->
            "Vert"

        Teal ->
            "Turquoise"

        Blue ->
            "Bleu"

        Violet ->
            "Mauve"

        Purple ->
            "Violet"

        Pink ->
            "Rose"

        Brown ->
            "Marron"

        Grey ->
            "Gris"

        Black ->
            "Noir"


ja : Color -> String
ja color =
    case color of
        Red ->
            "赤"

        Orange ->
            "オレンジ"

        Yellow ->
            "黄色"

        Olive ->
            "オリーブ"

        Green ->
            "緑"

        Teal ->
            "ティール"

        Blue ->
            "青"

        Violet ->
            "バイオレット"

        Purple ->
            "紫"

        Pink ->
            "ピンク"

        Brown ->
            "茶色"

        Grey ->
            "グレー"

        Black ->
            "黒"


pt : Color -> String
pt color =
    case color of
        Red ->
            "Vermelho"

        Orange ->
            "Laranja"

        Yellow ->
            "Amarelo"

        Olive ->
            "Oliva"

        Green ->
            "Verde"

        Teal ->
            "Azul-petróleo"

        Blue ->
            "Azul"

        Violet ->
            "Violeta"

        Purple ->
            "Roxo"

        Pink ->
            "Rosa"

        Brown ->
            "Marrom"

        Grey ->
            "Cinza"

        Black ->
            "Preto"


zh : Color -> String
zh color =
    case color of
        Red ->
            "紅色"

        Orange ->
            "橙色"

        Yellow ->
            "黃色"

        Olive ->
            "橄欖綠"

        Green ->
            "綠色"

        Teal ->
            "藍綠色"

        Blue ->
            "藍色"

        Violet ->
            "紫羅蘭色"

        Purple ->
            "紫色"

        Pink ->
            "粉紅色"

        Brown ->
            "棕色"

        Grey ->
            "灰色"

        Black ->
            "黑色"
