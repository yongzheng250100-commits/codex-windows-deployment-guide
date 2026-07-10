Write-Host @"
=================================
 Codex Backup Tool V4.0
=================================
"@

$source = "$env:USERPROFILE\.codex"
$backupRoot = ".\backup"
if (-not (Test-Path $backupRoot)) { New-Item -ItemType Directory -Path $backupRoot -Force | Out-Null }

$target = "$backupRoot\codex-$(Get-Date -Format yyyyMMdd-HHmmss)"

if (Test-Path $source) {
    Write-Host "Backing up $source ..."
    Copy-Item $source $target -Recurse -Force
    Write-Host @"

Backup completed:
  Source: $source
  Target: $target
  Size:   $((Get-ChildItem $target -Recurse | Measure-Object Length -Sum).Sum / 1MB -as [int]) MB
"@
} else {
    Write-Host "ERROR: Source not found: $source" -ForegroundColor Red
}
