{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Basics exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )


type alias Texts =
    { incoming : String
    , outgoing : String
    , deleted : String
    , tags : String
    , items : String
    , submit : String
    , submitThisForm : String
    , cancel : String
    , delete : String
    , created : String
    , edit : String
    , back : String
    , backToList : String
    , searchPlaceholder : String
    , selectPlaceholder : String
    , id : String
    , ok : String
    , yes : String
    , no : String
    , chooseTag : String
    , loading : String
    , name : String
    , organization : String
    , person : String
    , equipment : String
    , folder : String
    , date : String
    , correspondent : String
    , concerning : String
    , customFields : String
    , direction : String
    , folderNotOwnerWarning : String
    , shares : String
    , sources : String
    , periodicQueries : String
    , notificationHooks : String
    }


gb : Texts
gb =
    { incoming = "Incoming"
    , outgoing = "Outgoing"
    , deleted = "Deleted"
    , tags = "Tags"
    , items = "Items"
    , submit = "Submit"
    , submitThisForm = "Submit this form"
    , cancel = "Cancel"
    , delete = "Delete"
    , created = "Created"
    , edit = "Edit"
    , back = "Back"
    , backToList = "Back to list"
    , searchPlaceholder = "Search…"
    , selectPlaceholder = "Select…"
    , id = "Id"
    , ok = "Ok"
    , yes = "Yes"
    , no = "No"
    , chooseTag = "Choose a tag…"
    , loading = "Loading…"
    , name = "Name"
    , organization = "Organization"
    , person = "Person"
    , equipment = "Equipment"
    , folder = "Folder"
    , date = "Date"
    , correspondent = "Correspondent"
    , concerning = "Concerning"
    , customFields = "Custom Fields"
    , direction = "Direction"
    , folderNotOwnerWarning =
        """
You are **not a member** of this folder. This item will be **hidden**
from any search now. Use a folder where you are a member of to make this
item visible. This message will disappear then.
                      """
    , shares = "Shares"
    , sources = "Sources"
    , periodicQueries = "Periodic Queries"
    , notificationHooks = "Webhooks"
    }


de : Texts
de =
    { incoming = "Eingehend"
    , outgoing = "Ausgehend"
    , deleted = "Gelöscht"
    , tags = "Tags"
    , items = "Dokumente"
    , submit = "Speichern"
    , submitThisForm = "Formular abschicken"
    , cancel = "Abbrechen"
    , delete = "Löschen"
    , created = "Erstellt"
    , edit = "Ändern"
    , back = "Zurück"
    , backToList = "Zurück zur Liste"
    , searchPlaceholder = "Suche…"
    , selectPlaceholder = "Auswahl…"
    , id = "ID"
    , ok = "Ok"
    , yes = "Ja"
    , no = "Nein"
    , chooseTag = "Wähle einen Tag…"
    , loading = "Laden…"
    , name = "Name"
    , organization = "Organisation"
    , person = "Person"
    , equipment = "Ausstattung"
    , folder = "Ordner"
    , date = "Datum"
    , correspondent = "Korrespondent"
    , concerning = "Betreffend"
    , customFields = "Benutzerfelder"
    , direction = "Richtung"
    , folderNotOwnerWarning =
        """
Du bist *kein* Mitglied dieses Ordners. Dokumnte, welche durch diese
URL hochgeladen werden, sind für dich in der Suche *nicht* sichtbar.
Nutze lieber einen Ordner, dem Du als Mitglied zugeordnet bist. Diese
Nachricht verschwindet dann.
                      """
    , shares = "Freigaben"
    , sources = "Quellen"
    , periodicQueries = "Periodische Abfragen"
    , notificationHooks = "Webhooks"
    }


fr : Texts
fr =
    { incoming = "Recus"
    , outgoing = "Envoyés"
    , deleted = "Supprimés"
    , tags = "Tags"
    , items = "Documents"
    , submit = "Envoyer"
    , submitThisForm = "Envoyer ce formulaire"
    , cancel = "Annuler"
    , delete = "Supprimer"
    , created = "Créé"
    , edit = "Editer"
    , back = "Retour"
    , backToList = "Retour à la liste"
    , searchPlaceholder = "Rechercher…"
    , selectPlaceholder = "Sélectionner…"
    , id = "Id"
    , ok = "Ok"
    , yes = "Oui"
    , no = "Non"
    , chooseTag = "Choisir un  tag…"
    , loading = "Chargement…"
    , name = "Nom"
    , organization = "Organisation"
    , person = "Personne"
    , equipment = "Équipement"
    , folder = "Dossier"
    , date = "Date"
    , correspondent = "Correspondant"
    , concerning = "Concerné"
    , customFields = "Champs Personnalisés"
    , direction = "Direction"
    , folderNotOwnerWarning =
        """
Vous n'êtes **pas membre** de ce dossier. Ce document sera désormais
**masqué** de toute recherche. Utilisez un dossier dont vous êtes membre
afin de rendre ce document visible. Ce message sera ainsi masqué.
                      """
    , shares = "Partages"
    , sources = "Sources"
    , periodicQueries = "Requêtes Périodiques"
    , notificationHooks = "Webhooks"
    }


ja : Texts
ja =
    { incoming = "受信"
    , outgoing = "送信"
    , deleted = "削除済み"
    , tags = "タグ"
    , items = "アイテム"
    , submit = "送信"
    , submitThisForm = "このフォームを送信する"
    , cancel = "キャンセル"
    , delete = "削除"
    , created = "作成日"
    , edit = "編集"
    , back = "戻る"
    , backToList = "リストに戻る"
    , searchPlaceholder = "検索…"
    , selectPlaceholder = "選択…"
    , id = "ID"
    , ok = "OK"
    , yes = "はい"
    , no = "いいえ"
    , chooseTag = "タグを選択…"
    , loading = "読み込み中…"
    , name = "名称"
    , organization = "組織"
    , person = "人物"
    , equipment = "機器"
    , folder = "フォルダ"
    , date = "日付"
    , correspondent = "対応者"
    , concerning = "件名"
    , customFields = "カスタムフィールド"
    , direction = "方向"
    , folderNotOwnerWarning =
        """
You are **not a member** of this folder. This item will be **hidden**
from any search now. Use a folder where you are a member of to make this
item visible. This message will disappear then.
                      """
    , shares = "共有"
    , sources = "ソース"
    , periodicQueries = "定期クエリ"
    , notificationHooks = "Webhook"
    }


pt : Texts
pt =
    { incoming = "Entrada"
    , outgoing = "Saída"
    , deleted = "Excluídos"
    , tags = "Etiquetas"
    , items = "Itens"
    , submit = "Enviar"
    , submitThisForm = "Enviar este formulário"
    , cancel = "Cancelar"
    , delete = "Excluir"
    , created = "Criado"
    , edit = "Editar"
    , back = "Voltar"
    , backToList = "Voltar para a lista"
    , searchPlaceholder = "Buscar…"
    , selectPlaceholder = "Selecionar…"
    , id = "ID"
    , ok = "Ok"
    , yes = "Sim"
    , no = "Não"
    , chooseTag = "Escolha uma etiqueta…"
    , loading = "Carregando…"
    , name = "Nome"
    , organization = "Organização"
    , person = "Pessoa"
    , equipment = "Equipamento"
    , folder = "Pasta"
    , date = "Data"
    , correspondent = "Correspondente"
    , concerning = "Assunto"
    , customFields = "Campos personalizados"
    , direction = "Direção"
    , folderNotOwnerWarning =
        """
Você **não é membro** desta pasta. Este item ficará **oculto**
de qualquer busca agora. Use uma pasta da qual você seja membro para tornar este
item visível. Esta mensagem desaparecerá depois.
                      """
    , shares = "Compartilhamentos"
    , sources = "Fontes"
    , periodicQueries = "Consultas periódicas"
    , notificationHooks = "Webhooks"
    }


zh : Texts
zh =
    { incoming = "收件"
    , outgoing = "寄件"
    , deleted = "已刪除"
    , tags = "標籤"
    , items = "文件"
    , submit = "送出"
    , submitThisForm = "送出此表單"
    , cancel = "取消"
    , delete = "刪除"
    , created = "建立時間"
    , edit = "編輯"
    , back = "返回"
    , backToList = "返回列表"
    , searchPlaceholder = "搜尋…"
    , selectPlaceholder = "選擇…"
    , id = "ID"
    , ok = "確定"
    , yes = "是"
    , no = "否"
    , chooseTag = "選擇標籤…"
    , loading = "載入中…"
    , name = "名稱"
    , organization = "組織"
    , person = "人員"
    , equipment = "設備"
    , folder = "資料夾"
    , date = "日期"
    , correspondent = "往來對象"
    , concerning = "相關對象"
    , customFields = "自訂欄位"
    , direction = "方向"
    , folderNotOwnerWarning =
        """
您**不是**此資料夾的成員。此文件現在將**不會出現**
在任何搜尋結果中。請改用您是成員的資料夾，
文件才會顯示，屆時此訊息也會消失。
                      """
    , shares = "分享"
    , sources = "來源"
    , periodicQueries = "定期查詢"
    , notificationHooks = "Webhook"
    }
