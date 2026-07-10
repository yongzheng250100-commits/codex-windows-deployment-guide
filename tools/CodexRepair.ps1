Write-Host "
Codex Repair Center V4.0
"


$path="$env:USERPROFILE\.codex"


if(Test-Path $path)
{

$backup=
"$path-backup-$(Get-Date -Format yyyyMMddHHmm)"


Copy-Item `
$path `
$backup `
-Recurse


Write-Host:

"Backup:"
$backup

}



# 清理缓存


Remove-Item `
"$path\.tmp" `
-Recurse `
-Force `
-ErrorAction SilentlyContinue



Write-Host "

Repair Completed

"