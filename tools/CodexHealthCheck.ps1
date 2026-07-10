Write-Host @"
=================================
 Codex Health Check V4.0
=================================
"@

$report = @()

function Check($name, $result) {
    if ($result) { $status = "OK" } else { $status = "FAILED" }
    $report += "$name : $status"
    Write-Host "$name : $status"
}

# PowerShell Version
Check "PowerShell Version" ($PSVersionTable.PSVersion.Major -ge 7)

# Codex CLI
$codex = Get-Command codex -ErrorAction SilentlyContinue
Check "Codex Command" ($null -ne $codex)

# .codex Folder
Check ".codex Folder" (Test-Path "$env:USERPROFILE\.codex")

# .codex/config Folder
Check ".codex/config Folder" (Test-Path "$env:USERPROFILE\.codex\config")

# Sandbox Config
Check "Sandbox Config" (Test-Path "$env:USERPROFILE\.codex\config\sandbox*")

# MCP Config
Check "MCP Config" (Test-Path "$env:USERPROFILE\.codex\config\mcp*")

# Network: GitHub
$net = Test-NetConnection github.com -Port 443 -WarningAction SilentlyContinue
Check "GitHub Network" ($net.TcpTestSucceeded)

# Network: OpenAI (optional)
try {
    $openaiNet = Test-NetConnection api.openai.com -Port 443 -WarningAction SilentlyContinue
    Check "OpenAI Network" ($openaiNet.TcpTestSucceeded)
} catch { Check "OpenAI Network" $false }

# Disk Space
$drive = Get-PSDrive C | Select-Object -ExpandProperty Free
$diskOk = $drive -gt 1GB
Check "Disk Space (>1GB)" $diskOk

# Output report
$report | Out-File ".\reports\health-report.txt"
Write-Host @"

报告生成: reports\health-report.txt
"@
