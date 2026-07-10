Write-Host @"
=================================
 Codex Repair Center V4.0
=================================
"@

$path = "$env:USERPROFILE\.codex"
$backupDir = ".\backup"
if (-not (Test-Path $backupDir)) { New-Item -ItemType Directory -Path $backupDir -Force | Out-Null }

if (Test-Path $path) {
    $backup = "$backupDir\codex-backup-$(Get-Date -Format yyyyMMddHHmmss)"
    Write-Host "Creating backup..."
    Copy-Item $path $backup -Recurse -Force
    Write-Host "Backup saved to: $backup"
}

# Clear temp cache
Write-Host "Cleaning temporary files..."
$tmpPaths = @(
    "$env:USERPROFILE\.codex\.tmp",
    "$env:USERPROFILE\.codex\cache",
    "$env:USERPROFILE\.codex\temp"
)
foreach ($t in $tmpPaths) {
    if (Test-Path $t) {
        Remove-Item "$t\*" -Recurse -Force -ErrorAction SilentlyContinue
        Write-Host "  Cleaned: $t"
    }
}

# Verify config integrity
Write-Host "Verifying config integrity..."
$configFiles = @(
    "$env:USERPROFILE\.codex\config\sandbox.json",
    "$env:USERPROFILE\.codex\config\mcp.json",
    "$env:USERPROFILE\.codex\config\api.json"
)
foreach ($cf in $configFiles) {
    if (Test-Path $cf) {
        try {
            $null = Get-Content $cf -Raw | ConvertFrom-Json
            Write-Host "  Config OK: $cf"
        } catch {
            Write-Host "  Config CORRUPT: $cf - manual review needed" -ForegroundColor Yellow
        }
    }
}

Write-Host @"

Repair Completed
"@
