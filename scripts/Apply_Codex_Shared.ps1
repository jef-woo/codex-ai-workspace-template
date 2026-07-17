[CmdletBinding()]
param(
    [string]$Workspace
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($Workspace)) {
    $Workspace = Split-Path -LiteralPath $PSScriptRoot -Parent
}

$workspaceRoot = [System.IO.Path]::GetFullPath($Workspace).TrimEnd('\')
$sharedRoot = Join-Path $workspaceRoot '_system\sync\codex_shared'
$sharedAgents = Join-Path $sharedRoot 'AGENTS.md'
$sharedConfig = Join-Path $sharedRoot 'config_shared.toml'
$codexHome = Join-Path $env:USERPROFILE '.codex'
$targetAgents = Join-Path $codexHome 'AGENTS.md'
$targetConfig = Join-Path $codexHome 'config.toml'

foreach ($requiredFile in @($sharedAgents, $sharedConfig)) {
    if (-not (Test-Path -LiteralPath $requiredFile -PathType Leaf)) {
        throw "Required shared file does not exist: $requiredFile"
    }
}

if (-not (Test-Path -LiteralPath $codexHome -PathType Container)) {
    New-Item -ItemType Directory -Path $codexHome | Out-Null
}

$timestamp = Get-Date -Format 'yyyyMMdd-HHmmss'
$backupRoot = Join-Path $codexHome "sync_backups\$timestamp"
New-Item -ItemType Directory -Path $backupRoot -Force | Out-Null

if (Test-Path -LiteralPath $targetAgents -PathType Leaf) {
    Copy-Item -LiteralPath $targetAgents -Destination (Join-Path $backupRoot 'AGENTS.md')
}
if (Test-Path -LiteralPath $targetConfig -PathType Leaf) {
    Copy-Item -LiteralPath $targetConfig -Destination (Join-Path $backupRoot 'config.toml')
}

Copy-Item -LiteralPath $sharedAgents -Destination $targetAgents -Force

$sharedLines = @(Get-Content -LiteralPath $sharedConfig -Encoding UTF8)
$targetConfigExists = Test-Path -LiteralPath $targetConfig -PathType Leaf
$targetText = if ($targetConfigExists) {
    [System.IO.File]::ReadAllText($targetConfig, [System.Text.Encoding]::UTF8)
} else {
    ''
}
$targetLines = if ($targetConfigExists) {
    @(Get-Content -LiteralPath $targetConfig -Encoding UTF8)
} else {
    @()
}

# Only replace supported top-level keys that are actually declared in the shared file.
$supportedTopKeys = @('service_tier', 'model', 'model_reasoning_effort')
$sharedTopKeys = [System.Collections.Generic.HashSet[string]]::new(
    [System.StringComparer]::OrdinalIgnoreCase
)
$managedSections = [System.Collections.Generic.HashSet[string]]::new(
    [System.StringComparer]::OrdinalIgnoreCase
)
$sharedTopLines = [System.Collections.Generic.List[string]]::new()
$sharedSectionLines = [System.Collections.Generic.List[string]]::new()
$sharedSection = ''

foreach ($line in $sharedLines) {
    if ($line -match '^\s*\[(.+)\]\s*$') {
        $sharedSection = $Matches[1]
        [void]$managedSections.Add($sharedSection)
        $sharedSectionLines.Add($line)
        continue
    }

    if ($sharedSection) {
        $sharedSectionLines.Add($line)
    } elseif ($line -match '^\s*([A-Za-z0-9_]+)\s*=') {
        $key = $Matches[1]
        if ($supportedTopKeys -contains $key) {
            [void]$sharedTopKeys.Add($key)
            $sharedTopLines.Add($line)
        }
    }
}

$preservedLines = [System.Collections.Generic.List[string]]::new()
$targetSection = ''
$skipSection = $false

foreach ($line in $targetLines) {
    if ($line -match '^\s*\[(.+)\]\s*$') {
        $targetSection = $Matches[1]
        $skipSection = $managedSections.Contains($targetSection)
        if (-not $skipSection) {
            $preservedLines.Add($line)
        }
        continue
    }

    if ($skipSection) {
        continue
    }

    if (
        -not $targetSection -and
        $line -match '^\s*([A-Za-z0-9_]+)\s*=' -and
        $sharedTopKeys.Contains($Matches[1])
    ) {
        continue
    }

    $preservedLines.Add($line)
}

$mergedLines = [System.Collections.Generic.List[string]]::new()
foreach ($line in $sharedTopLines) {
    $mergedLines.Add($line)
}
if ($sharedTopLines.Count -gt 0 -and $preservedLines.Count -gt 0) {
    $mergedLines.Add('')
}
foreach ($line in $preservedLines) {
    $mergedLines.Add($line)
}
if ($sharedSectionLines.Count -gt 0 -and $mergedLines.Count -gt 0) {
    $mergedLines.Add('')
}
foreach ($line in $sharedSectionLines) {
    $mergedLines.Add($line)
}

$lineEnding = if ($targetText.Contains("`r`n")) {
    "`r`n"
} elseif ($targetText.Contains("`n")) {
    "`n"
} else {
    [System.Environment]::NewLine
}
$hadTrailingNewline = if ($targetConfigExists) {
    $targetText.EndsWith("`n")
} else {
    $true
}
$mergedText = [string]::Join($lineEnding, $mergedLines)
if ($hadTrailingNewline -and $mergedLines.Count -gt 0) {
    $mergedText += $lineEnding
}

if (-not $targetConfigExists -or $mergedText -cne $targetText) {
    $withBom = $false
    if ($targetConfigExists) {
        $targetBytes = [System.IO.File]::ReadAllBytes($targetConfig)
        $withBom = (
            $targetBytes.Length -ge 3 -and
            $targetBytes[0] -eq 0xEF -and
            $targetBytes[1] -eq 0xBB -and
            $targetBytes[2] -eq 0xBF
        )
    }
    [System.IO.File]::WriteAllText(
        $targetConfig,
        $mergedText,
        [System.Text.UTF8Encoding]::new($withBom)
    )
}

Write-Output 'Shared Codex instructions and portable settings were applied.'
Write-Output "Backup: $backupRoot"
Write-Output 'Restart Codex, then install and authorize only the plugins you need.'
