#Requires -Version 5.1

<#
.SYNOPSIS
    todo_cli - manage your tasks from the terminal.

.DESCRIPTION
    Shows a menu and repeats it until you choose Exit.

    Work in progress: the menu and the help work. Adding, listing, completing
    and deleting tasks are added in the next development phases.

.EXAMPLE
    .\todo_cli.ps1
    Starts the menu.

.NOTES
    Project : todo_cli
    Requires: Windows PowerShell 5.1 or PowerShell 7+
    Help    : Keep the empty line between the first line and the start of this
              help block. Without it, Get-Help does not find this help.
    License : MIT (see LICENSE)
#>


# ---------------------------------------------------------------------------
# Screens
# ---------------------------------------------------------------------------

function Show-Menu {
    <#
    .SYNOPSIS
        Prints the title and the menu options.
    #>

    # '=' * 24 repeats the text 24 times.
    $frameLine = '=' * 24

    Write-Host ''
    Write-Host $frameLine -ForegroundColor Cyan
    Write-Host '       TODO CLI' -ForegroundColor Cyan
    Write-Host $frameLine -ForegroundColor Cyan
    Write-Host ''
    Write-Host '1. Add task'
    Write-Host '2. List tasks'
    Write-Host '3. Complete task'
    Write-Host '4. Delete task'
    Write-Host '5. Help'
    Write-Host '6. Exit'
    Write-Host ''
}


function Show-Help {
    <#
    .SYNOPSIS
        Explains every menu option.
    #>

    Write-Host ''
    Write-Host 'HELP' -ForegroundColor Cyan
    Write-Host 'Type the number of an option and press Enter.'
    Write-Host ''
    Write-Host '1. Add task       Create a new task (not available yet)'
    Write-Host '2. List tasks     Show all tasks (not available yet)'
    Write-Host '3. Complete task  Mark a task as completed (not available yet)'
    Write-Host '4. Delete task    Delete a task (not available yet)'
    Write-Host '5. Help           Show this text'
    Write-Host '6. Exit           Close the program'
}


function Show-NotAvailable {
    <#
    .SYNOPSIS
        Temporary message for menu options that are not built yet.
    #>
    param(
        [string] $FeatureName
    )

    Write-Host ''
    Write-Host "$FeatureName is not available yet." -ForegroundColor Yellow
}


# ---------------------------------------------------------------------------
# Menu loop
# ---------------------------------------------------------------------------

function Start-TodoCli {
    <#
    .SYNOPSIS
        Shows the menu and runs the chosen option, until the user exits.
    #>

    $keepRunning = $true

    while ($keepRunning) {
        Show-Menu

        # Read-Host always returns text, so the options below are texts too.
        # Trim() removes spaces before and after the input.
        $choice = (Read-Host 'Select an option').Trim()

        switch ($choice) {
            '1' { Show-NotAvailable -FeatureName 'Add task' }
            '2' { Show-NotAvailable -FeatureName 'List tasks' }
            '3' { Show-NotAvailable -FeatureName 'Complete task' }
            '4' { Show-NotAvailable -FeatureName 'Delete task' }
            '5' { Show-Help }
            '6' {
                Write-Host ''
                Write-Host 'Goodbye!' -ForegroundColor Green

                # Do not use "break" here: inside a switch it only leaves the
                # switch, not the while loop.
                $keepRunning = $false
            }
            default {
                Write-Host ''
                Write-Host 'Invalid option. Please enter a number from 1 to 6.' -ForegroundColor Yellow
            }
        }
    }
}


# ---------------------------------------------------------------------------
# Start of the program
# ---------------------------------------------------------------------------

# This block runs only when the script is started (.\todo_cli.ps1).
# When the file is "dot-sourced" (. .\todo_cli.ps1), only the functions above
# are loaded, so they can be tested without opening the menu.
if ($MyInvocation.InvocationName -ne '.') {
    Start-TodoCli
}
