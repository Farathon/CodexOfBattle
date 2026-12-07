# Deploys the addon source (E:\Codex of Battle\CodexOfBattle) into the game's AddOns folder.
# The AddOns copy is a mirror: files removed from the source are removed there too.
# Usage:  powershell -ExecutionPolicy Bypass -File "E:\Codex of Battle\tools\deploy.ps1"
param(
    [string]$AddOnsDir = 'E:\World of Warcraft Forever\World of Warcraft\_forever_\Interface\AddOns'
)
$ErrorActionPreference = 'Stop'

$root   = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root 'CodexOfBattle'
$target = Join-Path $AddOnsDir 'CodexOfBattle'

if (-not (Test-Path (Join-Path $source 'CodexOfBattle.toc'))) { throw "Source addon not found: $source" }
if (-not (Test-Path $AddOnsDir)) { throw "AddOns folder not found: $AddOnsDir" }

robocopy $source $target /MIR /NJH /NJS /NDL /NP /R:1 /W:1 | Out-Host
if ($LASTEXITCODE -ge 8) { throw "robocopy failed with code $LASTEXITCODE" }

$version = (Select-String -Path (Join-Path $source 'CodexOfBattle.toc') -Pattern '^## Version:\s*(.+)$').Matches[0].Groups[1].Value.Trim()
Write-Host "Deployed Codex of Battle $version -> $target  (in game: /reload)"
exit 0
