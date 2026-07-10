
内容：

```powershell
Write-Host "
=================================
 Codex Health Check V4.0
=================================
"


$report=@()


function Check($name,$result)
{

if($result)
{
$status="OK"
}
else
{
$status="FAILED"
}


$report += "$name : $status"

Write-Host "$name : $status"

}



# PowerShell

Check `
"PowerShell Version" `
($PSVersionTable.PSVersion.Major -ge 7)



# Codex

$codex =
Get-Command codex `
-ErrorAction SilentlyContinue


Check `
"Codex Command" `
($null -ne $codex)



# Config

Check `
".codex Folder" `
(Test-Path "$env:USERPROFILE\.codex")



# Network

$net =
Test-NetConnection github.com -Port 443


Check `
"GitHub Network" `
($net.TcpTestSucceeded)



# Output


$report |
Out-File `
".\reports\health-report.txt"


Write-Host "

报告生成:

reports\health-report.txt

"