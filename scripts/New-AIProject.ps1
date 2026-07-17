param(
    # AI_WORKSPACE directory names use underscores between words; hyphens are rejected for tool compatibility.
    [Parameter(Mandatory = $true)]
    [ValidatePattern('^[a-zA-Z0-9][a-zA-Z0-9._]*$')]
    [string]$Name,

    [ValidateSet('project', 'learning')]
    [string]$Kind = 'project'
)

$ErrorActionPreference = 'Stop'

$workspace = [System.IO.Path]::GetFullPath((Join-Path $PSScriptRoot '..'))
$containerName = if ($Kind -eq 'learning') { 'learning' } else { 'projects' }
$template = [System.IO.Path]::GetFullPath((Join-Path $workspace "_templates\$Kind"))
$container = [System.IO.Path]::GetFullPath((Join-Path $workspace $containerName))
$destination = [System.IO.Path]::GetFullPath((Join-Path $container $Name))

if (-not $destination.StartsWith($container + [System.IO.Path]::DirectorySeparatorChar, [System.StringComparison]::OrdinalIgnoreCase)) {
    throw 'The destination is outside the allowed project container.'
}

if (-not (Test-Path -LiteralPath $template)) {
    throw "Template does not exist: $template"
}

if (Test-Path -LiteralPath $destination) {
    throw "Destination already exists: $destination"
}

New-Item -ItemType Directory -Path $destination | Out-Null
Get-ChildItem -Force -LiteralPath $template |
    Copy-Item -Recurse -Force -Destination $destination

$statePath = Join-Path $destination 'knowledge\STATE.md'
if (Test-Path -LiteralPath $statePath) {
    $today = Get-Date -Format 'yyyy-MM-dd'
    $utf8 = New-Object System.Text.UTF8Encoding($false)
    $content = [System.IO.File]::ReadAllText($statePath, $utf8)
    $content = $content.Replace('YYYY-MM-DD', $today)
    [System.IO.File]::WriteAllText($statePath, $content, $utf8)
}

Write-Output "Created ${Kind}: $destination"
Write-Output 'Next: fill knowledge\CHARTER.md and knowledge\STATE.md.'
