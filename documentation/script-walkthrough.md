# Script walkthrough

This document explains how every part of [`src/todo_cli.ps1`](../src/todo_cli.ps1) works. It
grows with each development phase.

## What happens when the script runs

1. PowerShell reads the file from top to bottom. A `function` block is only **stored**, not run.
2. The last lines call `Start-TodoCli`.
3. `Start-TodoCli` shows the menu, reads the choice and calls the matching function.
4. This repeats until the user chooses `6`.

## The top of the file

- `#Requires -Version 5.1` stops the script with a clear error on older PowerShell versions.
- The `<# ... #>` block is *comment-based help*. `Get-Help .\src\todo_cli.ps1` displays it.

## Screens

### `Show-Menu`

Prints the title and options with `Write-Host`, which writes text to the screen.
`'=' * 24` repeats a text, so the line does not have to be typed out.

### `Show-Help`

Prints one line per menu option.

### `Show-NotAvailable`

A temporary message for options that are not built yet. It has one **parameter**:

```powershell
param(
    [string] $FeatureName
)
```

The caller supplies the value: `Show-NotAvailable -FeatureName 'Add task'`. One function can
therefore serve four menu options. In `"$FeatureName is not available yet."`, the double quotes
make PowerShell insert the value. Single quotes would print the text `$FeatureName`.

## Menu loop: `Start-TodoCli`

- **`while ($keepRunning)`** repeats its block for as long as the variable is `$true`.
- **`Read-Host`** waits for input and always returns text. `.Trim()` removes surrounding
  spaces, so `" 1 "` also works.
- **`switch ($choice)`** compares the input with each value and runs the matching block.
  `default` runs when nothing matches, which handles all invalid input in one place.
- **Exit** sets `$keepRunning = $false`, so the loop ends after the current round. `break`
  would not work here: inside a `switch` it only leaves the `switch`.

## Start of the program

```powershell
if ($MyInvocation.InvocationName -ne '.') {
    Start-TodoCli
}
```

`$MyInvocation` is an automatic variable that describes how the script was started.

| Command | Result |
|---|---|
| `.\src\todo_cli.ps1` | Functions are loaded and the menu starts |
| `. .\src\todo_cli.ps1` (dot, space) | Functions are loaded, no menu |

The second form is called *dot-sourcing*. It lets you call one function on its own, for example
`Show-Help`, and the automated tests will use it too.
