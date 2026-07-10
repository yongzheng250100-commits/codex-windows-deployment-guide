Write-Host "Codex Repair Tool"


$path="$env:USERPROFILE\.codex"


if(Test-Path $path)
{

Copy-Item `
$path `
"$path-backup-$(Get-Date -Format yyyyMMdd)" `
-Recurse

}


Write-Host "配置备份完成"


Remove-Item `
"$path\.tmp" `
-Recurse `
-Force `
-ErrorAction SilentlyContinue


Write-Host "临时文件清理完成"