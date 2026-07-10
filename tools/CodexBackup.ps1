$source="$env:USERPROFILE\.codex"

$target=
".\backup\codex-$(Get-Date -Format yyyyMMdd)"


Copy-Item `
$source `
$target `
-Recurse


Write-Host "

Backup completed:

$target

"