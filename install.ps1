param(
    [ValidateSet("codex", "claude", "both")]
    [string]$Target = "both"
)

$ErrorActionPreference = "Stop"

$repoRoot = Split-Path -Parent $MyInvocation.MyCommand.Path
$skillName = "six-sigma-verification-stage"
$source = Join-Path $repoRoot "skills\$skillName"

if (-not (Test-Path $source)) {
    throw "Skill folder not found: $source"
}

function Install-Skill {
    param([string]$DestinationRoot)

    $destination = Join-Path $DestinationRoot $skillName
    New-Item -ItemType Directory -Force -Path $DestinationRoot | Out-Null
    if (Test-Path $destination) {
        Remove-Item -Recurse -Force -Path $destination
    }
    Copy-Item -Recurse -Path $source -Destination $destination
    Write-Host "Installed $skillName to $destination"
}

if ($Target -eq "codex" -or $Target -eq "both") {
    Install-Skill -DestinationRoot (Join-Path $HOME ".codex\skills")
}

if ($Target -eq "claude" -or $Target -eq "both") {
    Install-Skill -DestinationRoot (Join-Path $HOME ".claude\skills")
}
