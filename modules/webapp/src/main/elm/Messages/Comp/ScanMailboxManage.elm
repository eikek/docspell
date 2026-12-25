{-
   Copyright 2020 Eike K. & Contributors

   SPDX-License-Identifier: AGPL-3.0-or-later
-}


module Messages.Comp.ScanMailboxManage exposing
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
import Messages.Comp.ScanMailboxForm
import Messages.Comp.ScanMailboxTable


type alias Texts =
    { basics : Messages.Basics.Texts
    , form : Messages.Comp.ScanMailboxForm.Texts
    , table : Messages.Comp.ScanMailboxTable.Texts
    , httpError : Http.Error -> String
    , newTask : String
    , createNewTask : String
    , taskCreated : String
    , taskUpdated : String
    , taskStarted : String
    , taskDeleted : String
    }


gb : TimeZone -> Texts
gb tb =
    { basics = Messages.Basics.gb
    , form = Messages.Comp.ScanMailboxForm.gb tb
    , table = Messages.Comp.ScanMailboxTable.gb
    , httpError = Messages.Comp.HttpError.gb
    , newTask = "New Task"
    , createNewTask = "Create a new scan mailbox task"
    , taskCreated = "Task created."
    , taskUpdated = "Task updated."
    , taskStarted = "Task started."
    , taskDeleted = "Task deleted."
    }


de : TimeZone -> Texts
de tz =
    { basics = Messages.Basics.de
    , form = Messages.Comp.ScanMailboxForm.de tz
    , table = Messages.Comp.ScanMailboxTable.de
    , httpError = Messages.Comp.HttpError.de
    , newTask = "Neuer Auftrag"
    , createNewTask = "Einen neuen E-Mail-Suchauftrag erstellen"
    , taskCreated = "Auftrag erstellt."
    , taskUpdated = "Auftrag aktualisiert."
    , taskStarted = "Auftrag gestartet."
    , taskDeleted = "Auftrag gelöscht."
    }


fr : TimeZone -> Texts
fr tb =
    { basics = Messages.Basics.fr
    , form = Messages.Comp.ScanMailboxForm.fr tb
    , table = Messages.Comp.ScanMailboxTable.fr
    , httpError = Messages.Comp.HttpError.fr
    , newTask = "Nouvelle tâche"
    , createNewTask = "Créer une nouvelle tâche de surveillance de boite mail"
    , taskCreated = "Tâche créé"
    , taskUpdated = "Tâche mise à jour"
    , taskStarted = "Tâche démarrée."
    , taskDeleted = "Tâche supprimée."
    }


ja : TimeZone -> Texts
ja tb =
    { basics = Messages.Basics.ja
    , form = Messages.Comp.ScanMailboxForm.ja tb
    , table = Messages.Comp.ScanMailboxTable.ja
    , httpError = Messages.Comp.HttpError.ja
    , newTask = "新しいタスク"
    , createNewTask = "新しいスキャンメールボックスタスクを作成"
    , taskCreated = "タスクを作成しました。"
    , taskUpdated = "タスクを更新しました。"
    , taskStarted = "タスクを開始しました。"
    , taskDeleted = "タスクを削除しました。"
    }


pt : TimeZone -> Texts
pt tb =
    { basics = Messages.Basics.pt
    , form = Messages.Comp.ScanMailboxForm.pt tb
    , table = Messages.Comp.ScanMailboxTable.pt
    , httpError = Messages.Comp.HttpError.pt
    , newTask = "Nova tarefa"
    , createNewTask = "Criar uma nova tarefa de verificação de caixa de e-mail"
    , taskCreated = "Tarefa criada."
    , taskUpdated = "Tarefa atualizada."
    , taskStarted = "Tarefa iniciada."
    , taskDeleted = "Tarefa excluída."
    }


zh : TimeZone -> Texts
zh tb =
    { basics = Messages.Basics.zh
    , form = Messages.Comp.ScanMailboxForm.zh tb
    , table = Messages.Comp.ScanMailboxTable.zh
    , httpError = Messages.Comp.HttpError.zh
    , newTask = "新增任務"
    , createNewTask = "建立新的掃描信箱任務"
    , taskCreated = "任務已建立。"
    , taskUpdated = "任務已更新。"
    , taskStarted = "任務已開始。"
    , taskDeleted = "任務已刪除。"
    }
