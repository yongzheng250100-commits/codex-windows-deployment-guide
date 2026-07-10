

内容：

```powershell
Write-Host "================================"
Write-Host " Codex Desktop Windows 自动安装"
Write-Host " Knowledge Base V4.0"
Write-Host "================================"


# 检查管理员权限

$currentUser =
[Security.Principal.WindowsIdentity]::GetCurrent()

$principal =
New-Object Security.Principal.WindowsPrincipal($currentUser)


if(!$principal.IsInRole(
[Security.Principal.WindowsBuiltInRole]::Administrator))
{
Write-Host "请使用管理员PowerShell运行"
exit
}


# 创建目录

$codex="$env:USERPROFILE\.codex"


if(!(Test-Path $codex))
{
mkdir $codex
}


Write-Host "✓ .codex目录检查完成"


# 网络检测

Test-NetConnection github.com -Port 443


Write-Host ""
Write-Host "安装检查完成"
Write-Host "下一步运行 diagnose.ps1"