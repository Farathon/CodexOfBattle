# Deploys the addon (the repository root, see AddonFiles.ps1) into the game's AddOns folder.
# The AddOns copy is a mirror: files removed from the addon are removed there too.
# Usage:  powershell -ExecutionPolicy Bypass -File "E:\Codex of Battle\tools\deploy.ps1"
param(
    [string]$AddOnsDir = 'E:\World of Warcraft Forever\World of Warcraft\_forever_\Interface\AddOns'
)
$ErrorActionPreference = 'Stop'
. (Join-Path $PSScriptRoot 'AddonFiles.ps1')

$root   = Split-Path -Parent $PSScriptRoot
$toc    = Join-Path $root 'CodexOfBattle.toc'
$target = Join-Path $AddOnsDir 'CodexOfBattle'

if (-not (Test-Path $toc)) { throw "Addon not found: $toc" }
if (-not (Test-Path $AddOnsDir)) { throw "AddOns folder not found: $AddOnsDir" }

$files = @(Get-AddonFiles -Root $root)
if (-not $files) { throw "No addon files found in $root" }
New-Item -ItemType Directory -Force $target | Out-Null

# Copy new and changed files.
foreach ($rel in $files) {
    $src = Join-Path $root $rel
    $dst = Join-Path $target $rel
    $s = Get-Item $src
    $d = Get-Item $dst -ErrorAction SilentlyContinue
    if (-not $d -or $d.Length -ne $s.Length -or $d.LastWriteTimeUtc -ne $s.LastWriteTimeUtc) {
        New-Item -ItemType Directory -Force (Split-Path -Parent $dst) | Out-Null
        Copy-Item $src $dst -Force
        Write-Host "  copied  $rel"
    }
}

# Remove files that are no longer part of the addon, then empty folders.
$keep = @{}
foreach ($rel in $files) { $keep[$rel.ToLowerInvariant()] = $true }
Get-ChildItem $target -Recurse -File | ForEach-Object {
    $rel = $_.FullName.Substring($target.Length + 1).Replace('\', '/')
    if (-not $keep.ContainsKey($rel.ToLowerInvariant())) { Remove-Item $_.FullName -Force; Write-Host "  removed $rel" }
}
Get-ChildItem $target -Recurse -Directory | Sort-Object { $_.FullName.Length } -Descending |
    Where-Object { -not (Get-ChildItem $_.FullName -Force) } | Remove-Item -Force

$version = (Select-String -Path $toc -Pattern '^## Version:\s*(.+)$').Matches[0].Groups[1].Value.Trim()
Write-Host "Deployed Codex of Battle $version ($($files.Count) files) -> $target  (in game: /reload)"
exit 0
