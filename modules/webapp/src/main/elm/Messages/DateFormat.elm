{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.DateFormat exposing
    ( format
    , formatDateLong
    , formatDateShort
    , formatDateTimeLong
    , formatDateTimeShort
    , formatIsoDateTimeUtc
    )

import Data.TimeZone exposing (TimeZone)
import DateFormat exposing (Token)
import DateFormat.Language as DL
import Messages.UiLanguage exposing (UiLanguage(..))
import Time
    exposing
        ( Month(..)
        , Weekday(..)
        , Zone
        )


type alias DateTimeMsg =
    { dateLong : List Token
    , dateShort : List Token
    , dateTimeLong : List Token
    , dateTimeShort : List Token
    , lang : DL.Language
    }


get : UiLanguage -> DateTimeMsg
get lang =
    case lang of
        English ->
            gb

        German ->
            de

        French ->
            fr

        Japanese ->
            ja

        Portuguese ->
            pt

        Chinese ->
            zh


format : UiLanguage -> TimeZone -> (DateTimeMsg -> List Token) -> Int -> String
format lang zone pattern millis =
    let
        msg =
            get lang

        fmt =
            DateFormat.formatWithLanguage msg.lang (pattern msg)
    in
    fmt (Data.TimeZone.toZone zone) (Time.millisToPosix millis)


formatDateTimeLong : UiLanguage -> TimeZone -> Int -> String
formatDateTimeLong lang zone millis =
    format lang zone .dateTimeLong millis


formatDateLong : UiLanguage -> TimeZone -> Int -> String
formatDateLong lang zone millis =
    format lang zone .dateLong millis


formatDateShort : UiLanguage -> TimeZone -> Int -> String
formatDateShort lang zone millis =
    format lang zone .dateShort millis


formatDateTimeShort : UiLanguage -> TimeZone -> Int -> String
formatDateTimeShort lang zone millis =
    format lang zone .dateTimeShort millis


isoDateTimeFormatter : List Token
isoDateTimeFormatter =
    [ DateFormat.yearNumber
    , DateFormat.text "-"
    , DateFormat.monthFixed
    , DateFormat.text "-"
    , DateFormat.dayOfMonthFixed
    , DateFormat.text "T"
    , DateFormat.hourMilitaryNumber
    , DateFormat.text ":"
    , DateFormat.minuteFixed
    , DateFormat.text ":"
    , DateFormat.secondFixed
    , DateFormat.text "Z"
    ]


formatIsoDateTimeUtc : Int -> String
formatIsoDateTimeUtc millis =
    Time.millisToPosix millis
        |> DateFormat.format isoDateTimeFormatter Time.utc



--- Language Definitions


gb : DateTimeMsg
gb =
    { dateLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ", "
        , DateFormat.monthNameFull
        , DateFormat.text " "
        , DateFormat.dayOfMonthSuffix
        , DateFormat.text ", "
        , DateFormat.yearNumber
        ]
    , dateShort =
        [ DateFormat.yearNumber
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.dayOfMonthFixed
        ]
    , dateTimeLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ", "
        , DateFormat.monthNameFull
        , DateFormat.text " "
        , DateFormat.dayOfMonthSuffix
        , DateFormat.text ", "
        , DateFormat.yearNumber
        , DateFormat.text ", "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , dateTimeShort =
        [ DateFormat.yearNumber
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.dayOfMonthFixed
        , DateFormat.text " "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , lang = DL.english
    }


de : DateTimeMsg
de =
    { dateLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ", "
        , DateFormat.dayOfMonthSuffix
        , DateFormat.text " "
        , DateFormat.monthNameFull
        , DateFormat.text " "
        , DateFormat.yearNumber
        ]
    , dateShort =
        [ DateFormat.dayOfMonthFixed
        , DateFormat.text "."
        , DateFormat.monthFixed
        , DateFormat.text "."
        , DateFormat.yearNumber
        ]
    , dateTimeLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ". "
        , DateFormat.dayOfMonthSuffix
        , DateFormat.text " "
        , DateFormat.monthNameFull
        , DateFormat.text " "
        , DateFormat.yearNumber
        , DateFormat.text ", "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , dateTimeShort =
        [ DateFormat.dayOfMonthFixed
        , DateFormat.text "."
        , DateFormat.monthFixed
        , DateFormat.text "."
        , DateFormat.yearNumber
        , DateFormat.text " "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , lang = german
    }


{-| French date formats; must be reviewed!
-}
fr : DateTimeMsg
fr =
    { dateLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ", "
        , DateFormat.dayOfMonthSuffix
        , DateFormat.text " "
        , DateFormat.monthNameFull
        , DateFormat.text " "
        , DateFormat.yearNumber
        ]
    , dateShort =
        [ DateFormat.dayOfMonthFixed
        , DateFormat.text "."
        , DateFormat.monthFixed
        , DateFormat.text "."
        , DateFormat.yearNumber
        ]
    , dateTimeLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ". "
        , DateFormat.dayOfMonthSuffix
        , DateFormat.text " "
        , DateFormat.monthNameFull
        , DateFormat.text " "
        , DateFormat.yearNumber
        , DateFormat.text ", "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , dateTimeShort =
        [ DateFormat.dayOfMonthFixed
        , DateFormat.text "."
        , DateFormat.monthFixed
        , DateFormat.text "."
        , DateFormat.yearNumber
        , DateFormat.text " "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , lang = french
    }



--- Languages for the DateFormat module
-- French


{-| The French language!
-}
french : DL.Language
french =
    DL.Language
        toFrenchMonthName
        toFrenchMonthAbbreviation
        toFrenchWeekdayName
        (toFrenchWeekdayName >> String.left 3)
        toEnglishAmPm
        toFrenchOrdinalSuffix


toFrenchMonthName : Month -> String
toFrenchMonthName month =
    case month of
        Jan ->
            "janvier"

        Feb ->
            "février"

        Mar ->
            "mars"

        Apr ->
            "avril"

        May ->
            "mai"

        Jun ->
            "juin"

        Jul ->
            "juillet"

        Aug ->
            "août"

        Sep ->
            "septembre"

        Oct ->
            "octobre"

        Nov ->
            "novembre"

        Dec ->
            "décembre"


toFrenchMonthAbbreviation : Month -> String
toFrenchMonthAbbreviation month =
    case month of
        Jan ->
            "janv"

        Feb ->
            "févr"

        Mar ->
            "mars"

        Apr ->
            "avr"

        May ->
            "mai"

        Jun ->
            "juin"

        Jul ->
            "juil"

        Aug ->
            "août"

        Sep ->
            "sept"

        Oct ->
            "oct"

        Nov ->
            "nov"

        Dec ->
            "déc"


toFrenchWeekdayName : Weekday -> String
toFrenchWeekdayName weekday =
    case weekday of
        Mon ->
            "lundi"

        Tue ->
            "mardi"

        Wed ->
            "mercredi"

        Thu ->
            "jeudi"

        Fri ->
            "vendredi"

        Sat ->
            "samedi"

        Sun ->
            "dimanche"


toFrenchOrdinalSuffix : Int -> String
toFrenchOrdinalSuffix n =
    if n == 1 then
        "er"

    else
        ""



-- German


{-| The German language!
-}
german : DL.Language
german =
    let
        withDot str =
            str ++ "."
    in
    DL.Language
        toGermanMonthName
        (toGermanMonthName >> String.left 3 >> withDot)
        toGermanWeekdayName
        (toGermanWeekdayName >> String.left 2 >> withDot)
        toEnglishAmPm
        (\_ -> ".")


toGermanMonthName : Month -> String
toGermanMonthName month =
    case month of
        Jan ->
            "Januar"

        Feb ->
            "Februar"

        Mar ->
            "März"

        Apr ->
            "April"

        May ->
            "Mai"

        Jun ->
            "Juni"

        Jul ->
            "Juli"

        Aug ->
            "August"

        Sep ->
            "September"

        Oct ->
            "Oktober"

        Nov ->
            "November"

        Dec ->
            "Dezember"


toGermanWeekdayName : Weekday -> String
toGermanWeekdayName weekday =
    case weekday of
        Mon ->
            "Montag"

        Tue ->
            "Dienstag"

        Wed ->
            "Mittwoch"

        Thu ->
            "Donnerstag"

        Fri ->
            "Freitag"

        Sat ->
            "Samstag"

        Sun ->
            "Sonntag"



--- Copy from DateFormat.Language


toEnglishAmPm : Int -> String
toEnglishAmPm hour =
    if hour > 11 then
        "pm"

    else
        "am"


ja : DateTimeMsg
ja =
    { dateLong =
        [ DateFormat.yearNumber
        , DateFormat.text "年"
        , DateFormat.monthNumber
        , DateFormat.text "月"
        , DateFormat.dayOfMonthNumber
        , DateFormat.text "日("
        , DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ")"
        ]
    , dateShort =
        [ DateFormat.yearNumber
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.dayOfMonthFixed
        ]
    , dateTimeLong =
        [ DateFormat.yearNumber
        , DateFormat.text "年"
        , DateFormat.monthNumber
        , DateFormat.text "月"
        , DateFormat.dayOfMonthNumber
        , DateFormat.text "日("
        , DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ") "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , dateTimeShort =
        [ DateFormat.yearNumber
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.dayOfMonthFixed
        , DateFormat.text " "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , lang = japanese
    }



-- Japanese


{-| The Japanese language.
-}
japanese : DL.Language
japanese =
    DL.Language
        toJapaneseMonthName
        toJapaneseMonthName
        toJapaneseWeekdayName
        toJapaneseWeekdayName
        toEnglishAmPm
        (\_ -> "")


toJapaneseMonthName : Month -> String
toJapaneseMonthName month =
    case month of
        Jan ->
            "1月"

        Feb ->
            "2月"

        Mar ->
            "3月"

        Apr ->
            "4月"

        May ->
            "5月"

        Jun ->
            "6月"

        Jul ->
            "7月"

        Aug ->
            "8月"

        Sep ->
            "9月"

        Oct ->
            "10月"

        Nov ->
            "11月"

        Dec ->
            "12月"


toJapaneseWeekdayName : Weekday -> String
toJapaneseWeekdayName weekday =
    case weekday of
        Mon ->
            "月"

        Tue ->
            "火"

        Wed ->
            "水"

        Thu ->
            "木"

        Fri ->
            "金"

        Sat ->
            "土"

        Sun ->
            "日"


pt : DateTimeMsg
pt =
    { dateLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ", "
        , DateFormat.dayOfMonthFixed
        , DateFormat.text " de "
        , DateFormat.monthNameFull
        , DateFormat.text " de "
        , DateFormat.yearNumber
        ]
    , dateShort =
        [ DateFormat.dayOfMonthFixed
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.yearNumber
        ]
    , dateTimeLong =
        [ DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text ", "
        , DateFormat.dayOfMonthFixed
        , DateFormat.text " de "
        , DateFormat.monthNameFull
        , DateFormat.text " de "
        , DateFormat.yearNumber
        , DateFormat.text " "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , dateTimeShort =
        [ DateFormat.dayOfMonthFixed
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.yearNumber
        , DateFormat.text " "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , lang = portuguese
    }


{-| The Portuguese language!
-}
portuguese : DL.Language
portuguese =
    DL.Language
        toPortugueseMonthName
        toPortugueseMonthAbbreviation
        toPortugueseWeekdayName
        (toPortugueseWeekdayName >> String.left 3)
        toEnglishAmPm
        toPortugueseOrdinalSuffix


toPortugueseMonthName : Month -> String
toPortugueseMonthName month =
    case month of
        Jan ->
            "Janeiro"

        Feb ->
            "Fevereiro"

        Mar ->
            "Março"

        Apr ->
            "Abril"

        May ->
            "Maio"

        Jun ->
            "Junho"

        Jul ->
            "Julho"

        Aug ->
            "Agosto"

        Sep ->
            "Setembro"

        Oct ->
            "Outubro"

        Nov ->
            "Novembro"

        Dec ->
            "Dezembro"


toPortugueseMonthAbbreviation : Month -> String
toPortugueseMonthAbbreviation month =
    case month of
        Jan ->
            "Jan"

        Feb ->
            "Fev"

        Mar ->
            "Mar"

        Apr ->
            "Abr"

        May ->
            "Mai"

        Jun ->
            "Jun"

        Jul ->
            "Jul"

        Aug ->
            "Ago"

        Sep ->
            "Set"

        Oct ->
            "Out"

        Nov ->
            "Nov"

        Dec ->
            "Dez"


toPortugueseWeekdayName : Weekday -> String
toPortugueseWeekdayName weekday =
    case weekday of
        Mon ->
            "Segunda-feira"

        Tue ->
            "Terça-feira"

        Wed ->
            "Quarta-feira"

        Thu ->
            "Quinta-feira"

        Fri ->
            "Sexta-feira"

        Sat ->
            "Sábado"

        Sun ->
            "Domingo"


toPortugueseOrdinalSuffix : Int -> String
toPortugueseOrdinalSuffix n =
    "º"



zh : DateTimeMsg
zh =
    { dateLong =
        [ DateFormat.yearNumber
        , DateFormat.text "年"
        , DateFormat.monthNumber
        , DateFormat.text "月"
        , DateFormat.dayOfMonthNumber
        , DateFormat.text "日（"
        , DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text "）"
        ]
    , dateShort =
        [ DateFormat.yearNumber
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.dayOfMonthFixed
        ]
    , dateTimeLong =
        [ DateFormat.yearNumber
        , DateFormat.text "年"
        , DateFormat.monthNumber
        , DateFormat.text "月"
        , DateFormat.dayOfMonthNumber
        , DateFormat.text "日（"
        , DateFormat.dayOfWeekNameAbbreviated
        , DateFormat.text "） "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , dateTimeShort =
        [ DateFormat.yearNumber
        , DateFormat.text "/"
        , DateFormat.monthFixed
        , DateFormat.text "/"
        , DateFormat.dayOfMonthFixed
        , DateFormat.text " "
        , DateFormat.hourMilitaryNumber
        , DateFormat.text ":"
        , DateFormat.minuteFixed
        ]
    , lang = chinese
    }



-- Chinese (Traditional, Taiwan)


{-| The Chinese (Traditional, Taiwan) language.
-}
chinese : DL.Language
chinese =
    DL.Language
        toChineseMonthName
        toChineseMonthName
        toChineseWeekdayName
        toChineseWeekdayAbbreviation
        toChineseAmPm
        (\_ -> "")


toChineseMonthName : Month -> String
toChineseMonthName month =
    case month of
        Jan ->
            "1月"

        Feb ->
            "2月"

        Mar ->
            "3月"

        Apr ->
            "4月"

        May ->
            "5月"

        Jun ->
            "6月"

        Jul ->
            "7月"

        Aug ->
            "8月"

        Sep ->
            "9月"

        Oct ->
            "10月"

        Nov ->
            "11月"

        Dec ->
            "12月"


toChineseWeekdayName : Weekday -> String
toChineseWeekdayName weekday =
    case weekday of
        Mon ->
            "星期一"

        Tue ->
            "星期二"

        Wed ->
            "星期三"

        Thu ->
            "星期四"

        Fri ->
            "星期五"

        Sat ->
            "星期六"

        Sun ->
            "星期日"


toChineseWeekdayAbbreviation : Weekday -> String
toChineseWeekdayAbbreviation weekday =
    case weekday of
        Mon ->
            "週一"

        Tue ->
            "週二"

        Wed ->
            "週三"

        Thu ->
            "週四"

        Fri ->
            "週五"

        Sat ->
            "週六"

        Sun ->
            "週日"


toChineseAmPm : Int -> String
toChineseAmPm hour =
    if hour > 11 then
        "下午"

    else
        "上午"
