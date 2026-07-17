[CmdletBinding()]
param(
    [switch]$ApplyCodexShared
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

Push-Location $workspace
try {
    $status = & $gitCommand.Source status --porcelain
    if ($LASTEXITCODE -ne 0) {
        throw 'Unable to read Git status.'
    }
    if ($status) {
        throw 'Local changes exist. Run Sync_Push.ps1 or resolve them before pulling.'
    }

    & $gitCommand.Source pull --ff-only origin main
    if ($LASTEXITCODE -ne 0) {
        throw 'Git pull failed. No local files were force-overwritten.'
    }
} finally {
    Pop-Location
}

if ($ApplyCodexShared) {
    & (Join-Path $PSScriptRoot 'Apply_Codex_Shared.ps1')
}

Write-Output 'Workspace synchronization pull completed.'
