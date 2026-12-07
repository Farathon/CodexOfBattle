# Builds a release zip in dist\ (CodexOfBattle-<version>.zip, version read from the .toc).
# Zip entries use forward slashes and a top-level CodexOfBattle/ folder, as CurseForge expects.
# Usage:  powershell -ExecutionPolicy Bypass -File "E:\Codex of Battle\tools\package.ps1"
$ErrorActionPreference = 'Stop'
Add-Type -AssemblyName System.IO.Compression, System.IO.Compression.FileSystem

$root   = Split-Path -Parent $PSScriptRoot
$source = Join-Path $root 'CodexOfBattle'
$toc    = Join-Path $source 'CodexOfBattle.toc'
$version = (Select-String -Path $toc -Pattern '^## Version:\s*(.+)$').Matches[0].Groups[1].Value.Trim()
if (-not $version) { throw "No '## Version:' in $toc" }

$dist = Join-Path $root 'dist'
New-Item -ItemType Directory -Force $dist | Out-Null
$zipPath = Join-Path $dist "CodexOfBattle-$version.zip"
if (Test-Path $zipPath) { Remove-Item $zipPath }

$zip = [System.IO.Compression.ZipFile]::Open($zipPath, 'Create')
try {
    Get-ChildItem -Path $source -Recurse -File | Sort-Object FullName | ForEach-Object {
        $rel = $_.FullName.Substring($source.Length + 1).Replace('\', '/')
        [System.IO.Compression.ZipFileExtensions]::CreateEntryFromFile($zip, $_.FullName, "CodexOfBattle/$rel", 'Optimal') | Out-Null
    }
} finally { $zip.Dispose() }

Write-Host "Packaged $zipPath"
