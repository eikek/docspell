{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.PeriodicQueryTaskManage exposing
    ( Texts
    , de
    , fr
    , ja
    , gb
    , pt
    , zh
    )

import Data.TimeZone exposing (TimeZone)
import Http
import Messages.Basics
import Messages.Comp.HttpError
import Messages.Comp.PeriodicQueryTaskForm
import Messages.Comp.PeriodicQueryTaskList
import Messages.Data.ChannelType


type alias Texts =
    { basics : Messages.Basics.Texts
    , notificationForm : Messages.Comp.PeriodicQueryTaskForm.Texts
    , notificationTable : Messages.Comp.PeriodicQueryTaskList.Texts
    , httpError : Http.Error -> String
    , channelType : Messages.Data.ChannelType.Texts
    , newTask : String
    , createNewTask : String
    , taskCreated : String
    , taskUpdated : String
    , taskStarted : String
    , taskDeleted : String
    , matrix : String
    , gotify : String
    , email : String
    , httpRequest : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , notificationForm = Messages.Comp.PeriodicQueryTaskForm.gb tz
    , notificationTable = Messages.Comp.PeriodicQueryTaskList.gb
    , httpError = Messages.Comp.HttpError.gb
    , channelType = Messages.Data.ChannelType.gb
    , newTask = "New Task"
    , createNewTask = "Create a new notification task"
    , taskCreated = "Task created."
    , taskUpdated = "Task updated."
    , taskStarted = "Task started."
    , taskDeleted = "Task deleted."
    , matrix = "Matrix"
    , gotify = "Gotify"
    , email = "E-Mail"
    , httpRequest = "HTTP Request"
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , notificationForm = Messages.Comp.PeriodicQueryTaskForm.de tz
    , notificationTable = Messages.Comp.PeriodicQueryTaskList.de
    , httpError = Messages.Comp.HttpError.de
    , channelType = Messages.Data.ChannelType.de
    , newTask = "Neuer Auftrag"
    , createNewTask = "Erstelle einen neuen Benachrichtigungsauftrag"
    , taskCreated = "Auftrag erstellt."
    , taskUpdated = "Auftrag aktualisiert."
    , taskStarted = "Auftrag gestartet."
    , taskDeleted = "Auftrag gelöscht."
    , matrix = "Matrix"
    , gotify = "Gotify"
    , email = "E-Mail"
    , httpRequest = "HTTP Request"
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , notificationForm = Messages.Comp.PeriodicQueryTaskForm.fr tz
    , notificationTable = Messages.Comp.PeriodicQueryTaskList.gb
    , httpError = Messages.Comp.HttpError.fr
    , channelType = Messages.Data.ChannelType.fr
    , newTask = "Nouvelle tâche"
    , createNewTask = "Créer une nouvelle tache de notification"
    , taskCreated = "Tâche créée."
    , taskUpdated = "Tâche mise à jours."
    , taskStarted = "Tâche démarrée"
    , taskDeleted = "Tâche supprimée"
    , matrix = "Matrix"
    , gotify = "Gotify"
    , email = "E-Mail"
    , httpRequest = "Requête HTTP"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , notificationForm = Messages.Comp.PeriodicQueryTaskForm.ja tz
    , notificationTable = Messages.Comp.PeriodicQueryTaskList.ja
    , httpError = Messages.Comp.HttpError.ja
    , channelType = Messages.Data.ChannelType.ja
    , newTask = "新しいタスク"
    , createNewTask = "新しい通知タスクを作成"
    , taskCreated = "タスクを作成しました。"
    , taskUpdated = "タスクを更新しました。"
    , taskStarted = "タスクを開始しました。"
    , taskDeleted = "タスクを削除しました。"
    , matrix = "Matrix"
    , gotify = "Gotify"
    , email = "E-Mail"
    , httpRequest = "HTTPリクエスト"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , notificationForm = Messages.Comp.PeriodicQueryTaskForm.pt tz
    , notificationTable = Messages.Comp.PeriodicQueryTaskList.pt
    , httpError = Messages.Comp.HttpError.pt
    , channelType = Messages.Data.ChannelType.pt
    , newTask = "Nova Tarefa"
    , createNewTask = "Criar uma nova tarefa de notificação"
    , taskCreated = "Tarefa criada."
    , taskUpdated = "Tarefa atualizada."
    , taskStarted = "Tarefa iniciada."
    , taskDeleted = "Tarefa excluída."
    , matrix = "Matrix"
    , gotify = "Gotify"
    , email = "E-mail"
    , httpRequest = "Requisição HTTP"
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , notificationForm = Messages.Comp.PeriodicQueryTaskForm.zh tz
    , notificationTable = Messages.Comp.PeriodicQueryTaskList.zh
    , httpError = Messages.Comp.HttpError.zh
    , channelType = Messages.Data.ChannelType.zh
    , newTask = "新增任務"
    , createNewTask = "建立新的通知任務"
    , taskCreated = "任務已建立。"
    , taskUpdated = "任務已更新。"
    , taskStarted = "任務已開始。"
    , taskDeleted = "任務已刪除。"
    , matrix = "Matrix"
    , gotify = "Gotify"
    , email = "電子郵件"
    , httpRequest = "HTTP 請求"
    }
