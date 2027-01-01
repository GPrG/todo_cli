# todo_cli – Development Plan

This document describes what is built, in which order, and why. The original specification
is in [MVP_prompt.md](MVP_prompt.md).

## 1. Phases and status

`main` always works. Each feature is developed on its own short-lived branch and merged with
a pull request.

| # | Branch | Result | Status |
|---|---|---|---|
| 0 | `main` | Project setup | Done |
| 1 | `feature/menu` | Menu loop, Help, Exit | In progress |
| 2 | `feature/json-storage` | Read, save, corrupted-file recovery, first automated tests | Planned |
| 3 | `feature/add-task` | Add a task with title and optional description | Planned |
| 4 | `feature/list-tasks` | Show all tasks with ID and status | Planned |
| 5 | `feature/complete-task` | Mark a task as completed | Planned |
| 6 | `feature/delete-task` | Delete a task after confirmation | Planned |
| 7 | `docs/final-documentation` | Complete README and walkthrough | Planned |

## 2. Decisions

| # | Decision | Reason |
|---|---|---|
| D1 | One script file, organized in sections | Easier to follow than modules at this size |
| D2 | Tasks are stored in `data/tasks.json`, ignored by Git | Easy to inspect; personal tasks are never published |
| D3 | Menu options 1–4 are the task operations, 5 is Help, 6 is Exit | The menu example in the specification has no Help entry, but Help is required |
| D4 | IDs are never reused, even after a delete | "Task 3" always means the same task |
| D5 | Delete asks for confirmation | Deleting is permanent |
| D6 | Tests are a plain PowerShell script, without Pester | No dependency; the Pester 3.4 included with Windows uses outdated syntax |

## 3. Project structure

The planned final structure:

```text
todo_cli/
├── src/todo_cli.ps1                  the application
├── tests/test_todo_cli.ps1           automated checks, using a temporary data file
├── data/tasks.json                   created on first save, ignored by Git
├── documentation/
│   ├── MVP_prompt.md                 the original specification
│   ├── development-plan.md           this document
│   └── script-walkthrough.md         how every part of the script works
├── .gitignore
├── LICENSE
└── README.md
```

## 4. Architecture

```text
Start-TodoCli (menu loop)
   │  calls one function per menu option
   ▼
Menu actions:  Invoke-AddTask, Show-TaskList, Invoke-CompleteTask, Invoke-DeleteTask, Show-Help
   │  ask questions, print feedback      (helpers: Show-Menu, Read-TaskId)
   ▼
Task logic:    Add-Task, Complete-Task, Remove-Task
   │  change the data; no Read-Host or Write-Host
   ▼
Storage:       Read-TaskData, Save-TaskData, Backup-CorruptedTaskFile
   ▼
data/tasks.json
```

- Each layer only calls the one below it, so the task logic can be tested without a menu.
- Every action follows the same steps: read the file, change the data, save the file.
- Lower layers `throw` a clear message. The menu loop catches it, prints it and continues.
- A `-DataPath` parameter selects another JSON file. The tests use it.

## 5. JSON data structure

```json
{
  "nextId": 2,
  "tasks": [
    {
      "id": 1,
      "title": "Buy printer paper",
      "description": "A4, 80 g",
      "createdAt": "2026-12-30T10:15:00",
      "status": "Pending"
    }
  ]
}
```

- `nextId` is the ID for the next new task.
- The outer object also avoids a trap: in Windows PowerShell 5.1, piping a list with one
  item to `ConvertTo-Json` loses the `[ ]`.
- Dates are stored as ISO text, because 5.1 writes raw dates as `/Date(...)/`.
- `status` is `Pending` or `Completed`.

Protecting the data:

- **Missing file:** start with an empty list. The file is created on the first save.
- **Saving:** write a temporary file first, then replace `tasks.json`.
- **Corrupted file:** never overwrite it. Offer to rename it and start fresh, or to exit.

## 6. Edge cases

| Area | Case | Behaviour |
|---|---|---|
| Menu | Empty, text or unknown number | Message, show the menu again |
| Add | Empty title, or over 100 characters | Explain and ask again |
| Add | Quotes, umlauts, emoji | Saved and read back unchanged |
| IDs | Text, negative, very large or unknown | Clear message, data unchanged |
| IDs | Empty input | Cancel, back to the menu |
| Complete | Already completed | Say so, do not save |
| Complete/Delete | No tasks exist | Say so, do not ask for an ID |
| Delete | Anything other than `y` | Nothing is deleted |
| Delete | Last task, or the highest ID | List stays valid, ID is not reused |
| File | Missing, empty, corrupted or incomplete | See section 5 |
| File | Read-only or locked | Show the error, keep the original |

Out of scope: editing tasks, priorities, due dates, search, and two windows saving at the
same moment.

## 7. Testing

- **Automated:** from phase 2 on, `tests/test_todo_cli.ps1` checks storage and task logic in
  Windows PowerShell 5.1 and PowerShell 7.
- **Manual:** each phase is tried in the console with valid and invalid input.
- **Final check:** add two tasks, restart, list, complete one, delete one, restart, list.
  Then break the JSON file and check that recovery keeps the original contents.
