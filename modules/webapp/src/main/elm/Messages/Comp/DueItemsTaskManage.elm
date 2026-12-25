{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.DueItemsTaskManage exposing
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
import Messages.Comp.DueItemsTaskForm
import Messages.Comp.DueItemsTaskList
import Messages.Comp.HttpError
import Messages.Data.ChannelType


type alias Texts =
    { basics : Messages.Basics.Texts
    , notificationForm : Messages.Comp.DueItemsTaskForm.Texts
    , notificationTable : Messages.Comp.DueItemsTaskList.Texts
    , httpError : Http.Error -> String
    , channelType : Messages.Data.ChannelType.Texts
    , newTask : String
    , createNewTask : String
    , taskCreated : String
    , taskUpdated : String
    , taskStarted : String
    , taskDeleted : String
    }


gb : TimeZone -> Texts
gb tz =
    { basics = Messages.Basics.gb
    , notificationForm = Messages.Comp.DueItemsTaskForm.gb tz
    , notificationTable = Messages.Comp.DueItemsTaskList.gb
    , httpError = Messages.Comp.HttpError.gb
    , channelType = Messages.Data.ChannelType.gb
    , newTask = "New Task"
    , createNewTask = "Create a new notification task"
    , taskCreated = "Task created."
    , taskUpdated = "Task updated."
    , taskStarted = "Task started."
    , taskDeleted = "Task deleted."
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , notificationForm = Messages.Comp.DueItemsTaskForm.de tz
    , notificationTable = Messages.Comp.DueItemsTaskList.de
    , httpError = Messages.Comp.HttpError.de
    , channelType = Messages.Data.ChannelType.de
    , newTask = "Neuer Auftrag"
    , createNewTask = "Erstelle einen neuen Benachrichtigungsauftrag"
    , taskCreated = "Auftrag erstellt."
    , taskUpdated = "Auftrag aktualisiert."
    , taskStarted = "Auftrag gestartet."
    , taskDeleted = "Auftrag gelöscht."
    }


fr : TimeZone -> Texts
fr tz =
    { basics = Messages.Basics.fr
    , notificationForm = Messages.Comp.DueItemsTaskForm.fr tz
    , notificationTable = Messages.Comp.DueItemsTaskList.fr
    , httpError = Messages.Comp.HttpError.fr
    , channelType = Messages.Data.ChannelType.fr
    , newTask = "Nouvelle tâche"
    , createNewTask = "Créer une nouvelle tâche de notification"
    , taskCreated = "Tâche créée"
    , taskUpdated = "Tâche mise à jours"
    , taskStarted = "Tâche démarrée"
    , taskDeleted = "Tache supprimée"
    }


ja : TimeZone -> Texts
ja tz =
    { basics = Messages.Basics.ja
    , notificationForm = Messages.Comp.DueItemsTaskForm.ja tz
    , notificationTable = Messages.Comp.DueItemsTaskList.ja
    , httpError = Messages.Comp.HttpError.ja
    , channelType = Messages.Data.ChannelType.ja
    , newTask = "新しいタスク"
    , createNewTask = "新しい通知タスクを作成"
    , taskCreated = "タスクを作成しました。"
    , taskUpdated = "タスクを更新しました。"
    , taskStarted = "タスクを開始しました。"
    , taskDeleted = "タスクを削除しました。"
    }


pt : TimeZone -> Texts
pt tz =
    { basics = Messages.Basics.pt
    , notificationForm = Messages.Comp.DueItemsTaskForm.pt tz
    , notificationTable = Messages.Comp.DueItemsTaskList.pt
    , httpError = Messages.Comp.HttpError.pt
    , channelType = Messages.Data.ChannelType.pt
    , newTask = "Nova tarefa"
    , createNewTask = "Criar nova tarefa de notificação"
    , taskCreated = "Tarefa criada."
    , taskUpdated = "Tarefa atualizada."
    , taskStarted = "Tarefa iniciada."
    , taskDeleted = "Tarefa excluída."
    }


zh : TimeZone -> Texts
zh tz =
    { basics = Messages.Basics.zh
    , notificationForm = Messages.Comp.DueItemsTaskForm.zh tz
    , notificationTable = Messages.Comp.DueItemsTaskList.zh
    , httpError = Messages.Comp.HttpError.zh
    , channelType = Messages.Data.ChannelType.zh
    , newTask = "新增任務"
    , createNewTask = "建立新的通知任務"
    , taskCreated = "任務已建立。"
    , taskUpdated = "任務已更新。"
    , taskStarted = "任務已開始。"
    , taskDeleted = "任務已刪除。"
    }
