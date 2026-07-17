[CmdletBinding()]
param(
    [string]$Workspace
)

$ErrorActionPreference = 'Stop'

if ([string]::IsNullOrWhiteSpace($Workspace)) {
    $Workspace = Split-Path -LiteralPath $PSScriptRoot -Parent
}

$workspaceRoot = [System.IO.Path]::GetFullPath($Workspace).TrimEnd('\')
if (-not (Test-Path -LiteralPath $workspaceRoot -PathType Container)) {
    throw "Workspace does not exist: $workspaceRoot"
}

$forbiddenNames = @(
    'auth.json',
    'credentials.json',
    '.codex-global-state.json',
    'installation_id',
    'session_index.jsonl',
    'models_cache.json'
)
$forbiddenExtensions = @(
    '.pem',
    '.key',
    '.pfx',
    '.p12',
    '.sqlite',
    '.sqlite-shm',
    '.sqlite-wal',
    '.log'
)
$textExtensions = @(
    '.md',
    '.txt',
    '.toml',
    '.json',
    '.yaml',
    '.yml',
    '.ps1',
    '.py',
    '.cpp',
    '.c',
    '.h',
    '.hpp',
    '.xml',
    '.ini',
    '.cfg'
)
$credentialPatterns = @(
    '-----BEGIN (RSA |EC |DSA |OPENSSH )?PRIVATE KEY-----',
    'sk-[A-Za-z0-9_-]{20,}',
    'gh[pousr]_[A-Za-z0-9]{20,}',
    'github_pat_[A-Za-z0-9_]{20,}',
    '(?i)authorization\s*[:=]\s*["'']?bearer\s+[A-Za-z0-9._-]{12,}'
)

$violations = [System.Collections.Generic.List[string]]::new()
$files = Get-ChildItem -LiteralPath $workspaceRoot -Recurse -File -Force |
    Where-Object { $_.FullName -notlike "$workspaceRoot\.git\*" }

foreach ($file in $files) {
    $relativePath = $file.FullName.Substring($workspaceRoot.Length).TrimStart('\')
    $lowerName = $file.Name.ToLowerInvariant()
    $lowerExtension = $file.Extension.ToLowerInvariant()

    if ($relativePath -match '(^|[\\/])(cache|logs?|node_modules|\.venv)([\\/]|$)') {
        $violations.Add("Forbidden runtime path: $relativePath")
    }
    if ($forbiddenNames -contains $lowerName) {
        $violations.Add("Forbidden file name: $relativePath")
    }
    if ($forbiddenExtensions -contains $lowerExtension) {
        $violations.Add("Forbidden file type: $relativePath")
    }
    if ($lowerName -like '.env*' -and $lowerName -notin @('.env.example', '.env.sample')) {
        $violations.Add("Environment file: $relativePath")
    }

    if (
        $textExtensions -contains $lowerExtension -and
        $file.Length -le 5MB
    ) {
        $content = Get-Content -LiteralPath $file.FullName -Raw -Encoding UTF8
        foreach ($pattern in $credentialPatterns) {
            if ($content -match $pattern) {
                $violations.Add("Credential-shaped content: $relativePath")
                break
            }
        }
    }
}

if ($violations.Count -gt 0) {
    throw "Synchronization safety check failed:`n$($violations -join "`n")"
}

Write-Output "Synchronization safety check passed: $($files.Count) files inspected."
