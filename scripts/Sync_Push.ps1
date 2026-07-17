[CmdletBinding()]
param(
    [Parameter(Mandatory = $true)]
    [ValidateNotNullOrEmpty()]
    [string]$Message
)

$ErrorActionPreference = 'Stop'

$workspace = [System.IO.Path]::GetFullPath((Split-Path $PSScriptRoot -Parent))
$gitCommand = Get-Command git.exe -ErrorAction SilentlyContinue | Select-Object -First 1
if (-not $gitCommand) {
    throw 'Git is not installed or is not available in PATH.'
}
if (-not (Test-Path -LiteralPath (Join-Path $workspace '.git') -PathType Container)) {
    throw "This workspace is not a Git repository: $workspace"
}

& (Join-Path $PSScriptRoot 'Check_Sync_Safety.ps1')

Push-Location $workspace
try {
    & $gitCommand.Source fetch origin main
    if ($LASTEXITCODE -ne 0) {
        throw 'Unable to fetch origin/main. Stop before committing.'
    }

    $counts = (& $gitCommand.Source rev-list --left-right --count 'HEAD...origin/main') -split '\s+'
    if ($LASTEXITCODE -ne 0 -or $counts.Count -lt 2) {
        throw 'Unable to compare the local branch with origin/main.'
    }
    $behind = [int]$counts[1]
    if ($behind -gt 0) {
        throw 'The remote branch is ahead. Run Sync_Pull.ps1 before pushing.'
    }

    & $gitCommand.Source add --all
    if ($LASTEXITCODE -ne 0) {
        throw 'Unable to stage changes.'
    }

    & $gitCommand.Source diff --cached --quiet
    if ($LASTEXITCODE -eq 0) {
        Write-Output 'No changes to synchronize.'
        return
    }
    if ($LASTEXITCODE -ne 1) {
        throw 'Unable to inspect staged changes.'
    }

    & $gitCommand.Source commit -m $Message
    if ($LASTEXITCODE -ne 0) {
        throw 'Git commit failed.'
    }

    & $gitCommand.Source push origin main
    if ($LASTEXITCODE -ne 0) {
        throw 'Git push failed. The local commit remains available for retry.'
    }
} finally {
    Pop-Location
}

Write-Output 'Workspace synchronization push completed.'
