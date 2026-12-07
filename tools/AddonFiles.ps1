# Shared by deploy.ps1 and package.ps1: lists the files that make up the addon, so the local
# deploy, the local zip and the CurseForge package all contain the same files.
# The addon lives in the repository root. A file belongs to the addon unless it is
#   - git-ignored (dist/, IDEAS.md, CLAUDE.md ...),
#   - a dotfile or inside a dot-folder (.pkgmeta, .gitignore, .github/ ...), which the CurseForge packager always skips,
#   - listed under `ignore:` in .pkgmeta (docs, tools, assets ...).
# Returns paths relative to the repository root, with forward slashes.

function Get-AddonFiles {
    param([Parameter(Mandatory)][string]$Root)

    $pkgmeta = Join-Path $Root '.pkgmeta'
    $ignore = @()
    if (Test-Path $pkgmeta) {
        $inIgnore = $false
        foreach ($line in Get-Content $pkgmeta) {
            if ($line -match '^ignore:\s*$') { $inIgnore = $true; continue }
            if ($inIgnore -and $line -match '^\s+-\s*(.+?)\s*$') { $ignore += $Matches[1].Trim('"', "'").TrimEnd('/'); continue }
            if ($line -match '^\S') { $inIgnore = $false }
        }
    }

    # Tracked files plus new files that are not git-ignored (so an uncommitted new file still deploys).
    $files = git -C $Root ls-files --cached --others --exclude-standard
    if ($LASTEXITCODE -ne 0) { throw "git ls-files failed in $Root" }

    $files | Where-Object { $_ } | Sort-Object -Unique | Where-Object {
        $path = $_
        if ($path -match '(^|/)\.') { return $false }
        foreach ($i in $ignore) { if ($path -eq $i -or $path.StartsWith("$i/")) { return $false } }
        Test-Path (Join-Path $Root $path) -PathType Leaf   # skip files deleted but not yet staged
    }
}
