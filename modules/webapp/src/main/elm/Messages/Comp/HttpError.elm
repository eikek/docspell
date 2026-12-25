{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.HttpError exposing
    ( de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Http


gb : Http.Error -> String
gb err =
    let
        texts =
            { badUrl = \url -> "There is something wrong with this url: " ++ url
            , timeout = "There was a network timeout."
            , networkError = "There was a network error."
            , invalidResponseStatus =
                \status ->
                    "There was an invalid response status: " ++ String.fromInt status ++ "."
            , invalidInput = "Invalid input when processing the request."
            , notFound = "The requested resource doesn't exist."
            , invalidBody = \str -> "There was an error decoding the response: " ++ str
            , accessDenied = "Access denied"
            }
    in
    errorToString texts err


de : Http.Error -> String
de err =
    let
        texts =
            { badUrl = \url -> "Die URL ist falsch: " ++ url
            , timeout = "Es gab einen Netzwerk-Timeout."
            , networkError = "Es gab einen Netzwerk-Fehler."
            , invalidResponseStatus =
                \status ->
                    "Ein ungültiger Antwort-Code: " ++ String.fromInt status ++ "."
            , invalidInput = "Die Daten im Request waren ungültig."
            , notFound = "Die angegebene Ressource wurde nicht gefunden."
            , invalidBody = \str -> "Es gab einen Fehler beim Dekodieren der Antwort: " ++ str
            , accessDenied = "Zugriff verweigert"
            }
    in
    errorToString texts err


fr : Http.Error -> String
fr err =
    let
        texts =
            { badUrl = \url -> "Erreur avec l'url: " ++ url
            , timeout = "Délais d'attente réseau (timeout) expiré."
            , networkError = "Erreur de réseau"
            , invalidResponseStatus =
                \status ->
                    "Status de réponse invalide: " ++ String.fromInt status ++ "."
            , invalidInput = "Entrée invalide pour traiter la requête"
            , notFound = "La ressource demandée n'existe pas."
            , invalidBody = \str -> "Erreur en décodant la réponse: " ++ str
            , accessDenied = "Accès refusé"
            }
    in
    errorToString texts err



-- Error Utilities


type alias Texts =
    { badUrl : String -> String
    , timeout : String
    , networkError : String
    , invalidResponseStatus : Int -> String
    , invalidInput : String
    , notFound : String
    , invalidBody : String -> String
    , accessDenied : String
    }


errorToStringStatus : Texts -> Http.Error -> (Int -> String) -> String
errorToStringStatus texts error statusString =
    case error of
        Http.BadUrl url ->
            texts.badUrl url

        Http.Timeout ->
            texts.timeout

        Http.NetworkError ->
            texts.networkError

        Http.BadStatus status ->
            statusString status

        Http.BadBody str ->
            texts.invalidBody str


errorToString : Texts -> Http.Error -> String
errorToString texts error =
    let
        f sc =
            if sc == 404 then
                texts.notFound

            else if sc == 403 then
                texts.accessDenied

            else if sc >= 400 && sc < 500 then
                texts.invalidInput

            else
                texts.invalidResponseStatus sc
    in
    errorToStringStatus texts error f


ja : Http.Error -> String
ja err =
    let
        texts =
            { badUrl = \url -> "このURLに問題があります: " ++ url
            , timeout = "ネットワークタイムアウトが発生しました。"
            , networkError = "ネットワークエラーが発生しました。"
            , invalidResponseStatus =
                \status ->
                    "無効なレスポンスステータスです: " ++ String.fromInt status ++ "."
            , invalidInput = "リクエストの処理中に無効な入力がありました。"
            , notFound = "リクエストされたリソースが存在しません。"
            , invalidBody = \str -> "レスポンスのデコード中にエラーが発生しました: " ++ str
            , accessDenied = "アクセス拒否"
            }
    in
    errorToString texts err


pt : Http.Error -> String
pt err =
    let
        texts =
            { badUrl = \url -> "There is something wrong with this url: " ++ url
            , timeout = "Ocorreu um tempo limite de rede."
            , networkError = "Ocorreu um erro de rede."
            , invalidResponseStatus =
                \status ->
                    "There was an invalid response status: " ++ String.fromInt status ++ "."
            , invalidInput = "Entrada inválida ao processar a requisição."
            , notFound = "O recurso solicitado não existe."
            , invalidBody = \str -> "There was an error decoding the response: " ++ str
            , accessDenied = "Acesso negado"
            }
    in
    errorToString texts err


zh : Http.Error -> String
zh err =
    let
        texts =
            { badUrl = \url -> "此 URL 有問題：" ++ url
            , timeout = "網路連線逾時。"
            , networkError = "發生網路錯誤。"
            , invalidResponseStatus =
                \status ->
                    "收到無效的回應狀態：" ++ String.fromInt status ++ "。"
            , invalidInput = "處理請求時輸入無效。"
            , notFound = "所請求的資源不存在。"
            , invalidBody = \str -> "解碼回應時發生錯誤：" ++ str
            , accessDenied = "存取被拒"
            }
    in
    errorToString texts err
