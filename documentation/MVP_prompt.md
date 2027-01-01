# Project: todo_cli – PowerShell Task Manager
Act as a senior PowerShell developer and mentor. Help me build a beginner-friendly command-line task manager called `todo_cli`.

## 1. Project objectives
Create a simple PowerShell application that allows users to manage tasks directly from the terminal.
The application should support the following operations:
1. **Add:** Create a new task.
2. **List:** Display all tasks.
3. **Complete:** Mark a task as completed.
4. **Delete:** Delete an existing task.
5. **Help:** Display usage instructions.

The application must preserve tasks between executions using a JSON file.

## 2. Technical requirements
- Use PowerShell, preferably compatible with Windows PowerShell 5.1.
- Avoid external modules and unnecessary dependencies.
- Use JSON for persistent data storage.
- Assign each task a unique ID.
- Store the following properties:
  - ID
  - Title
  - Description (optional)
  - Creation date
  - Status (Pending / Completed)
- Validate user input and handle invalid operations gracefully.
- Handle missing or corrupted JSON files appropriately.
- Do not silently overwrite or delete existing data.
- Keep the implementation simple and suitable for a PowerShell beginner.

## 3. User interface
Provide a simple interactive console menu.

Example:

```text
========================
       TODO CLI
========================

1. Add task
2. List tasks
3. Complete task
4. Delete task
5. Exit

Select an option:
```

Display task IDs and statuses when listing tasks. Provide clear feedback after every operation.

## 4. Development approach
Before writing any code:
1. Inspect the current workspace and existing files.
2. Propose a project structure.
3. Explain the application architecture and how its components interact.
4. Define the JSON data structure with an example.
5. Break development into small, manageable features.
6. Suggest a Git branching strategy, with separate feature branches where appropriate.
7. Identify potential edge cases and testing requirements.

**Stop after presenting the development plan. Wait for my approval before implementing anything.**

## 5. Implementation and teaching guidelines
After I approve the plan:
- Develop the application incrementally.
- Explain the PowerShell concepts used in each feature.
- Prefer readable code over clever or overly compact solutions.
- Use functions to organize the code.
- Include comments where they genuinely help understanding.
- Explain error handling and JSON serialization.
- Test each feature before moving to the next one.
- Avoid introducing advanced concepts unless they provide a clear benefit.

I want to understand the code rather than simply receive a finished application.

## 6. Documentation
Create an English README.md containing:
- Project description
- Features
- Requirements
- Installation and execution instructions
- Usage examples
- JSON storage explanation
- Project structure

Also create a document explaining how every part of the script works.
Also propose a development-plan.md documenting the implementation phases and their status.

## 7. Git and portfolio
Prepare the project for publication on GitHub.
Use descriptive commits and small feature branches. Do not commit automatically or push anything to GitHub without my approval.
The final result should be a clean, functional and well-documented beginner PowerShell project suitable for an IT automation portfolio.
