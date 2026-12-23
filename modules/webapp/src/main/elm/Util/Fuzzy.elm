{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Util.Fuzzy exposing (match)

{-| Fuzzy matching for filtering lists in the UI.
-}


{-| True if the characters of the query appear in the given order in the
string. Case, whitespace and ASCII punctuation are ignored. Non-ASCII
characters are always significant.
-}
match : String -> String -> Bool
match query str =
    isSubsequence (normalize query) (normalize str)


normalize : String -> List Char
normalize str =
    String.toLower str
        -- lower casing turns a word final Σ into ς
        |> String.replace "ς" "σ"
        |> String.words
        |> String.concat
        |> String.filter isSignificant
        |> String.toList


{-| `Char.isLower` and `Char.isDigit` only know ASCII.
-}
isSignificant : Char -> Bool
isSignificant c =
    Char.isLower c || Char.isDigit c || Char.toCode c > 127


isSubsequence : List Char -> List Char -> Bool
isSubsequence needle haystack =
    case ( needle, haystack ) of
        ( [], _ ) ->
            True

        ( _, [] ) ->
            False

        ( n :: nrest, h :: hrest ) ->
            if n == h then
                isSubsequence nrest hrest

            else
                isSubsequence needle hrest
