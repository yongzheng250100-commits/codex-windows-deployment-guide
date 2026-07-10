Write-Host "Codex Windows Diagnostic"


Write-Host ""
Write-Host "1. Codex命令"

Get-Command codex


Write-Host ""
Write-Host "2. 用户目录"

dir $env:USERPROFILE\.codex


Write-Host ""
Write-Host "3. 网络"

Test-NetConnection github.com -Port 443


Write-Host ""
Write-Host "4. 端口"

netstat -ano | findstr LISTENING


Write-Host ""
Write-Host "诊断完成"