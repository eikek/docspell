{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Page.UserSettings exposing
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
import Messages.Comp.ChangePasswordForm
import Messages.Comp.DueItemsTaskManage
import Messages.Comp.EmailSettingsManage
import Messages.Comp.ImapSettingsManage
import Messages.Comp.NotificationChannelManage
import Messages.Comp.NotificationHookManage
import Messages.Comp.OtpSetup
import Messages.Comp.PeriodicQueryTaskManage
import Messages.Comp.ScanMailboxManage
import Messages.Comp.UiSettingsManage


type alias Texts =
    { basics : Messages.Basics.Texts
    , changePasswordForm : Messages.Comp.ChangePasswordForm.Texts
    , uiSettingsManage : Messages.Comp.UiSettingsManage.Texts
    , emailSettingsManage : Messages.Comp.EmailSettingsManage.Texts
    , imapSettingsManage : Messages.Comp.ImapSettingsManage.Texts
    , notificationManage : Messages.Comp.DueItemsTaskManage.Texts
    , scanMailboxManage : Messages.Comp.ScanMailboxManage.Texts
    , notificationHookManage : Messages.Comp.NotificationHookManage.Texts
    , periodicQueryTask : Messages.Comp.PeriodicQueryTaskManage.Texts
    , channelManage : Messages.Comp.NotificationChannelManage.Texts
    , otpSetup : Messages.Comp.OtpSetup.Texts
    , userSettings : String
    , uiSettings : String
    , notifications : String
    , scanMailbox : String
    , emailSettingSmtp : String
    , emailSettingImap : String
    , channelSettings : String
    , changePassword : String
    , uiSettingsInfo : String
    , scanMailboxInfo1 : String
    , scanMailboxInfo2 : String
    , otpMenu : String
    , dueItems : String
    , notificationInfoText : String
    , webhookInfoText : String
    , dueItemsInfoText : String
    , periodicQueryInfoText : String
    , channels : String
    , channelInfoText : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , changePasswordForm = Messages.Comp.ChangePasswordForm.gb
    , uiSettingsManage = Messages.Comp.UiSettingsManage.gb
    , emailSettingsManage = Messages.Comp.EmailSettingsManage.gb
    , imapSettingsManage = Messages.Comp.ImapSettingsManage.gb
    , notificationManage = Messages.Comp.DueItemsTaskManage.gb tz
    , scanMailboxManage = Messages.Comp.ScanMailboxManage.gb tz
    , notificationHookManage = Messages.Comp.NotificationHookManage.gb
    , periodicQueryTask = Messages.Comp.PeriodicQueryTaskManage.gb tz
    , channelManage = Messages.Comp.NotificationChannelManage.gb
    , otpSetup = Messages.Comp.OtpSetup.gb tz
    , userSettings = "User Settings"
    , uiSettings = "UI Settings"
    , notifications = "Notifications"
    , scanMailbox = "Scan Mailbox"
    , emailSettingSmtp = "E-Mail Settings (SMTP)"
    , emailSettingImap = "E-Mail Settings (IMAP)"
    , changePassword = "Change Password"
    , channelSettings = "Notification Channels"
    , uiSettingsInfo =
        "These settings only affect the web ui. Settings can be stored to the collective or to your personal user. Personal settings are prefered when both values exist."
    , scanMailboxInfo1 =
        "Docspell can scan folders of your mailbox to import your mails. "
            ++ "You need to provide a connection in "
            ++ "your e-mail (imap) settings."
    , scanMailboxInfo2 =
        """
            Docspell goes through all configured folders and imports
            mails matching the search criteria. Mails are skipped if
            they were imported in a previous run and the corresponding
            items still exist. After submitting a mail into docspell,
            you can choose to move it to another folder, to delete it
            or to just leave it there. In the latter case you should
            adjust the schedule to avoid reading over the same mails
            again."""
    , otpMenu = "Two Factor Authentication"
    , dueItems = "Due Items Query"
    , notificationInfoText = """

Docspell can send notification messages on various events. You can
choose from these channels to send messages:
[Matrix](https://matrix.org), [Gotify](https://gotify.net) or E-Mail.
At last you can send a plain http request with the event details in
its payload.

Additionally, you can setup queries that are executed periodically.
The results are send as a notification message.

A notification setting needs at least one communication channel, which
must be created before.

"""
    , webhookInfoText = """Webhooks execute http request upon certain events in docspell.
"""
    , dueItemsInfoText = """Docspell can notify you once the due dates of your items come closer.  """
    , periodicQueryInfoText = "You can define a custom query that gets executed periodically."
    , channels = "Notification Channels"
    , channelInfoText = "Channels are used to send notification messages."
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , changePasswordForm = Messages.Comp.ChangePasswordForm.de
    , uiSettingsManage = Messages.Comp.UiSettingsManage.de
    , emailSettingsManage = Messages.Comp.EmailSettingsManage.de
    , imapSettingsManage = Messages.Comp.ImapSettingsManage.de
    , notificationManage = Messages.Comp.DueItemsTaskManage.de tz
    , scanMailboxManage = Messages.Comp.ScanMailboxManage.de tz
    , notificationHookManage = Messages.Comp.NotificationHookManage.de
    , periodicQueryTask = Messages.Comp.PeriodicQueryTaskManage.de tz
    , channelManage = Messages.Comp.NotificationChannelManage.de
    , otpSetup = Messages.Comp.OtpSetup.de tz
    , userSettings = "Benutzereinstellung"
    , uiSettings = "Oberfläche"
    , notifications = "Benachrichtigungen"
    , scanMailbox = "E-Mail-Import"
    , emailSettingSmtp = "E-Mail-Einstellungen (SMTP)"
    , emailSettingImap = "E-Mail-Einstellungen (IMAP)"
    , channelSettings = "Benachrichtigungskanäle"
    , changePassword = "Passwort ändern"
    , uiSettingsInfo =
        "Diese Einstellungen sind für die Web-Oberfläche. Es kann entweder für das ganze Kollektiv Einstellungen gemacht werden oder persönliche. Die persönlichen Einstellungen werden bevorzugt, falls beide gesetzt sind."
    , scanMailboxInfo1 =
        """Docspell kann Postfächer durchsuchen und E-Mails importieren. Dafür sind
E-Mail-Einstellungen (IMAP) notwendig."""
    , scanMailboxInfo2 =
        """
            Docspell durchsucht alle konfigurierten Ordner in einem
            Postfach nach E-Mails, die den Suchkriterien entsprechen.
            E-Mails werden übersprungen, falls sie im letzten Lauf
            schon importiert wurden (und das Dokument noch existiert).
            Nachdem eine E-Mail in Docspell importiert ist, kann sie
            gelöscht, in einen anderen Ordner verschoben werden oder
            sie kann unberührt belassen werden. Für den letzteren Fall
            ist es gut, die Kriterien so zu gestalten, dass die
            gleichen E-Mails möglichst nicht noch einmal eingelesen
            werden."""
    , otpMenu = "Zwei-Faktor-Authentifizierung"
    , dueItems = "Fällige Dokumente"
    , notificationInfoText = """

Docspell kann Benachrichtigungen bei gewissen Ereignissen versenden.
Es kann aus diesen Versandkanälen gewählt werden:
[Matrix](https://matrix.org), [Gotify](https://gotify.net) oder
E-Mail. Zusätzlich kann das HTTP request direkt empfangen werden, was
alle Details zu einem Ereignis enthält.

Ausserdem können periodische Suchabfragen erstellt werden, dessen
Ergebnis dann als Benachrichtigung versendet wird.

Für eine Notifikation ist ein Kommunikationskanal notwendig, der zuvor
erstellt werden muss.

"""
    , webhookInfoText = """Webhooks versenden HTTP Requests wenn bestimmte Ereignisse in Docspell auftreten."""
    , dueItemsInfoText = """Docspell kann dich benachrichtigen, sobald das Fälligkeitsdatum von Dokumenten näher kommt. """
    , periodicQueryInfoText = "Hier können beliebige Abfragen definiert werden, welche regelmäßig ausgeführt werden."
    , channels = "Benachrichtigungskanäle"
    , channelInfoText = "Über Kanäle werden Notifizierungen versendet."
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , changePasswordForm = Messages.Comp.ChangePasswordForm.fr
    , uiSettingsManage = Messages.Comp.UiSettingsManage.fr
    , emailSettingsManage = Messages.Comp.EmailSettingsManage.fr
    , imapSettingsManage = Messages.Comp.ImapSettingsManage.fr
    , notificationManage = Messages.Comp.DueItemsTaskManage.fr tz
    , scanMailboxManage = Messages.Comp.ScanMailboxManage.fr tz
    , notificationHookManage = Messages.Comp.NotificationHookManage.fr
    , periodicQueryTask = Messages.Comp.PeriodicQueryTaskManage.fr tz
    , channelManage = Messages.Comp.NotificationChannelManage.fr
    , otpSetup = Messages.Comp.OtpSetup.fr tz
    , userSettings = "Paramètres utilisateur"
    , uiSettings = "Paramètres UI"
    , notifications = "Notifications"
    , scanMailbox = "Scanner Boite Mail"
    , emailSettingSmtp = "Configuration E-Mail (SMTP)"
    , emailSettingImap = "Configuration E-Mail (IMAP)"
    , changePassword = "Changer le mot de passe"
    , channelSettings = "Canaux de notifications"
    , uiSettingsInfo =
        "Ces paramètres n'affectent que l'interface web. Les paramètres peuvent être enregistrer "
            ++ " dans les profiles utilsateur ou de groupe. Les paramètres utilsateurs ont la priorité."
    , scanMailboxInfo1 =
        "Docspell scanne les dossiers de votre boite mail pour importer vos mails. "
            ++ "La connexion doit être configurée"
            ++ " dans les paramètres email (imap)."
    , scanMailboxInfo2 =
        """
            Docpsell parcourt tous les dossiers configurés et importe
            les mails correspondant aux critères de recherche. Les
            mails précédement importés (avec documents toujours présents)
            sont ignorés. Après import d'un mail dans docspell, il
            est possible de le déplacer dans un autre répertoire, le
            supprimer ou ne rien faire. Dans ce dernier cas
            la programmation devra être ajustée afin de ne pas
            relir ce mail encore une fois."""
    , otpMenu = "Authentification à 2 facteurs"
    , dueItems = "requête des Documents à échéance"
    , notificationInfoText = """

Docspell peut envoyer des notifications pour divers événements. 
Les canaux suivants sont possible pour envoyer des message: 
[Matrix](https://matrix.org), [Gotify](https://gotify.net) or E-Mail.
Enfin il est possible d'envoyer de vrai requête http avec les détails
de l'événement contenus dans le payload.

De plus, il est possible de paramétrer des requêtes exécutées périodiquement
dont les résultats seront transmis via une notification.

Le paramétrage d'une notification nécessite la création au préalable d'au
moins un canal de communication.

"""
    , webhookInfoText = """Les webhooksWebhooks executent une requête http en réponse à certains évenements dans docspell.
"""
    , dueItemsInfoText = """Docspell peut vous notifier quand la data d'échéance de vos documents approche.  """
    , periodicQueryInfoText = "Des requêtes périodiques peuvent être définies."
    , channels = "Canaux de notification"
    , channelInfoText = "Les canaux sont utilisés pour envoyer des messages de notification."
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , changePasswordForm = Messages.Comp.ChangePasswordForm.ja
    , uiSettingsManage = Messages.Comp.UiSettingsManage.ja
    , emailSettingsManage = Messages.Comp.EmailSettingsManage.ja
    , imapSettingsManage = Messages.Comp.ImapSettingsManage.ja
    , notificationManage = Messages.Comp.DueItemsTaskManage.ja tz
    , scanMailboxManage = Messages.Comp.ScanMailboxManage.ja tz
    , notificationHookManage = Messages.Comp.NotificationHookManage.ja
    , periodicQueryTask = Messages.Comp.PeriodicQueryTaskManage.ja tz
    , channelManage = Messages.Comp.NotificationChannelManage.ja
    , otpSetup = Messages.Comp.OtpSetup.ja tz
    , userSettings = "ユーザー設定"
    , uiSettings = "UI設定"
    , notifications = "通知"
    , scanMailbox = "メールボックスをスキャン"
    , emailSettingSmtp = "E-Mail設定 (SMTP)"
    , emailSettingImap = "E-Mail設定 (IMAP)"
    , changePassword = "パスワードの変更"
    , channelSettings = "通知チャンネル"
    , uiSettingsInfo =
        "これらの設定はWeb UIのみに影響します。設定はコレクティブまたは個人のユーザーに保存できます。両方の値が存在する場合、個人の設定が優先されます。"
    , scanMailboxInfo1 =
        "Docspellはメールボックスのフォルダをスキャンして、メールをインポートできます。 "
            ++ "接続情報を入力してください： "
            ++ "お使いのe-mail（IMAP）設定"
    , scanMailboxInfo2 =
        """\n            Docspellは、設定されたすべてのフォルダをスキャンし、検索条件に\n            一致するメールをインポートします。以前の実行ですでにインポートされ、\n            対応するアイテムがまだ存在する場合、そのメールはスキップされます。\n            Docspellへのメール送信後、別のフォルダへの移動、削除、またはそのまま\n            にするかを選択できます。後者の場合、同じメールを再度読み込まないよう\n            スケジュールを調整する必要があります。"""
    , otpMenu = "2要素認証"
    , dueItems = "期限切れアイテムの照会"
    , notificationInfoText = """

Docspell can send notification messages on various events. You can
choose from these channels to send messages:
[Matrix](https://matrix.org), [Gotify](https://gotify.net) or E-Mail.
At last you can send a plain http request with the event details in
its payload.

Additionally, you can setup queries that are executed periodically.
The results are send as a notification message.

A notification setting needs at least one communication channel, which
must be created before.

"""
    , webhookInfoText = """Webhooks execute http request upon certain events in docspell.
"""
    , dueItemsInfoText = """Docspell can notify you once the due dates of your items come closer.  """
    , periodicQueryInfoText = "You can define a custom query that gets executed periodically."
    , channels = "通知チャンネル"
    , channelInfoText = "Channels are used to send notification messages."
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , changePasswordForm = Messages.Comp.ChangePasswordForm.pt
    , uiSettingsManage = Messages.Comp.UiSettingsManage.pt
    , emailSettingsManage = Messages.Comp.EmailSettingsManage.pt
    , imapSettingsManage = Messages.Comp.ImapSettingsManage.pt
    , notificationManage = Messages.Comp.DueItemsTaskManage.pt tz
    , scanMailboxManage = Messages.Comp.ScanMailboxManage.pt tz
    , notificationHookManage = Messages.Comp.NotificationHookManage.pt
    , periodicQueryTask = Messages.Comp.PeriodicQueryTaskManage.pt tz
    , channelManage = Messages.Comp.NotificationChannelManage.pt
    , otpSetup = Messages.Comp.OtpSetup.pt tz
    , userSettings = "Configurações do Usuário"
    , uiSettings = "Configurações da Interface"
    , notifications = "Notificações"
    , scanMailbox = "Varredura da Caixa de E-mail"
    , emailSettingSmtp = "Configurações de E-Mail (SMTP)"
    , emailSettingImap = "Configurações de E-Mail (IMAP)"
    , changePassword = "Alterar Senha"
    , channelSettings = "Canais de Notificação"
    , uiSettingsInfo =
        "Estas configurações afetam apenas a interface web. As configurações podem ser salvas no coletivo ou no seu usuário pessoal. As configurações pessoais têm preferência quando ambos os valores existirem."
    , scanMailboxInfo1 =
        "O Docspell pode varrer pastas da sua caixa de e-mail para importar seus e-mails. "
            ++ "You need to provide a connection in "
            ++ "your e-mail (imap) settings."
    , scanMailboxInfo2 =
        """
            O Docspell percorre todas as pastas configuradas e importa
            os e-mails que correspondem aos critérios de busca. Os e-mails são ignorados se
            tiverem sido importados em uma execução anterior e os itens
            correspondentes ainda existirem. Após enviar um e-mail para o Docspell,
            você pode optar por movê-lo para outra pasta, excluí-lo
            ou simplesmente deixá-lo lá. Neste último caso, você deve
            ajustar o agendamento para evitar ler os mesmos e-mails
            novamente."""
    , otpMenu = "Autenticação de Dois Fatores"
    , dueItems = "Consulta de Itens Pendentes"
    , notificationInfoText = """

O Docspell pode enviar mensagens de notificação em vários eventos. Você pode
escolher entre estes canais para enviar mensagens:
[Matrix](https://matrix.org), [Gotify](https://gotify.net) ou E-Mail.
Por fim, você pode enviar uma requisição http simples com os detalhes do evento em
seu payload.

Além disso, você pode configurar consultas que são executadas periodicamente.
Os resultados são enviados como uma mensagem de notificação.

Uma configuração de notificação precisa de pelo menos um canal de comunicação, que
deve ser criado previamente.

"""
    , webhookInfoText = """Os Webhooks executam requisições http mediante determinados eventos no docspell.
"""
    , dueItemsInfoText = """O Docspell pode notificar você quando as datas de vencimento dos seus itens se aproximarem.  """
    , periodicQueryInfoText = "Você pode definir uma consulta personalizada que é executada periodicamente."
    , channels = "Canais de notificação"
    , channelInfoText = "Os canais são usados para enviar mensagens de notificação."
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , changePasswordForm = Messages.Comp.ChangePasswordForm.zh
    , uiSettingsManage = Messages.Comp.UiSettingsManage.zh
    , emailSettingsManage = Messages.Comp.EmailSettingsManage.zh
    , imapSettingsManage = Messages.Comp.ImapSettingsManage.zh
    , notificationManage = Messages.Comp.DueItemsTaskManage.zh tz
    , scanMailboxManage = Messages.Comp.ScanMailboxManage.zh tz
    , notificationHookManage = Messages.Comp.NotificationHookManage.zh
    , periodicQueryTask = Messages.Comp.PeriodicQueryTaskManage.zh tz
    , channelManage = Messages.Comp.NotificationChannelManage.zh
    , otpSetup = Messages.Comp.OtpSetup.zh tz
    , userSettings = "使用者設定"
    , uiSettings = "介面設定"
    , notifications = "通知"
    , scanMailbox = "掃描信箱"
    , emailSettingSmtp = "電子郵件設定（SMTP）"
    , emailSettingImap = "電子郵件設定（IMAP）"
    , changePassword = "變更密碼"
    , channelSettings = "通知管道"
    , uiSettingsInfo =
        "這些設定僅影響網頁介面。設定可儲存至群組或您的個人使用者。當兩者皆存在時，以個人設定優先。"
    , scanMailboxInfo1 =
        "Docspell 可掃描您信箱中的資料夾以匯入郵件。"
            ++ "您需要在"
            ++ "電子郵件（IMAP）設定中提供連線。"
    , scanMailboxInfo2 =
        """
            Docspell 會逐一檢查所有已設定的資料夾，匯入
            符合搜尋條件的郵件。若郵件已在先前執行時匯入，
            且對應文件仍然存在，則會略過該郵件。將郵件提交
            至 Docspell 後，您可以選擇將它移至其他資料夾、
            刪除它，或就讓它留在原處。若選擇留在原處，
            應調整排程，避免再次讀取相同的郵件。"""
    , otpMenu = "雙重驗證"
    , dueItems = "到期文件查詢"
    , notificationInfoText = """

Docspell 可在各種事件發生時傳送通知訊息。您可以
選擇以下管道傳送訊息：
[Matrix](https://matrix.org)、[Gotify](https://gotify.net) 或電子郵件。
最後，您也可以傳送一般的 HTTP 請求，並在內容中
附帶事件詳細資料。

此外，您可以設定定期執行的查詢，
結果將以通知訊息傳送。

通知設定至少需要一個通訊管道，
且必須事先建立。

"""
    , webhookInfoText = """Webhook 會在 Docspell 發生特定事件時執行 HTTP 請求。
"""
    , dueItemsInfoText = """當您的文件到期日接近時，Docspell 可通知您。"""
    , periodicQueryInfoText = "您可以定義定期執行的自訂查詢。"
    , channels = "通知管道"
    , channelInfoText = "管道用於傳送通知訊息。"
    }
