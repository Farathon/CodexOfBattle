# Builds a release zip in dist\ (CodexOfBattle-<version>.zip, version read from the .toc).
# Contains the same files as the CurseForge package (see AddonFiles.ps1 and .pkgmeta),
# under a top-level CodexOfBattle/ folder with forward-slash entries, as CurseForge expects.
# Usage:  powershell -ExecutionPolicy Bypass -File "E:\Codex of Battle\tools\package.ps1"
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem
. (Join-Path $PSScriptRoot 'AddonFiles.ps1')

$root    = Split-Path -Parent $PSScriptRoot
$toc     = Join-Path $root 'CodexOfBattle.toc'
$version = (Select-String -Path $toc -Pattern '^## Version:\s*(.+)$').Matches[0].Groups[1].Value.Trim()
if (-not $version) { throw "No '## Version:' in $toc" }

$files = @(Get-AddonFiles -Root $root)
$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
$zipPath = Join-Path $dist "CodexOfBattle-$version.zip"
if (Test-Path $zipPath) { Remove-Item $zipPath }

$zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
try {
    foreach ($rel in $files) {
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, (Join-Path $root $rel), "CodexOfBattle/$rel", 'Optimal') | Out-Null
    }
} finally { $zip.Dispose() }

Write-Host "Packaged $zipPath ($($files.Count) files)"
