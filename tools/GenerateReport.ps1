Write-Host @"
=================================
 Codex Report Generator V4.0
=================================
"@

$reportDir = ".\reports"
if (-not (Test-Path $reportDir)) { New-Item -ItemType Directory -Path $reportDir -Force | Out-Null }

$timestamp = Get-Date -Format "yyyy-MM-dd HH:mm:ss"
$hostname = $env:COMPUTERNAME
$username = $env:USERNAME

# Collect system info
$psVersion = $PSVersionTable.PSVersion.ToString()
$osInfo = (Get-CimInstance Win32_OperatingSystem).Caption
$dotNet = (Get-ItemProperty "HKLM:\SOFTWARE\Microsoft\NET Framework Setup\NDP\v4\Full" -Name Release -ErrorAction SilentlyContinue).Release

# Collect Codex info
$codexPath = "$env:USERPROFILE\.codex"
$codexExists = Test-Path $codexPath
$codexSize = if ($codexExists) { (Get-ChildItem $codexPath -Recurse | Measure-Object Length -Sum).Sum / 1MB -as [int] } else { 0 }

# Build HTML report
$html = @"
<!DOCTYPE html>
<html>
<head><title>Codex Health Report</title>
<style>
body { font-family: 'Segoe UI', sans-serif; max-width: 800px; margin: 40px auto; padding: 20px; }
h1 { color: #10a37f; border-bottom: 2px solid #10a37f; padding-bottom: 10px; }
table { width: 100%; border-collapse: collapse; margin: 20px 0; }
th, td { padding: 10px; text-align: left; border-bottom: 1px solid #ddd; }
th { background: #f5f5f5; }
.pass { color: green; } .fail { color: red; }
</style></head>
<body>
<h1>Codex Health Report</h1>
<p>Generated: $timestamp | Host: $hostname | User: $username</p>
<h2>System Information</h2>
<table>
<tr><th>Item</th><th>Value</th></tr>
<tr><td>OS</td><td>$osInfo</td></tr>
<tr><td>PowerShell</td><td>$psVersion</td></tr>
<tr><td>.NET Framework</td><td>$dotNet</td></tr>
</table>
<h2>Codex Status</h2>
<table>
<tr><th>Item</th><th>Status</th></tr>
<tr><td>Installation</td><td class='pass'>$(if($codexExists){'Present'}else{'Missing'})</td></tr>
<tr><td>Size</td><td>$codexSize MB</td></tr>
</table>
</body></html>
"@

$htmlPath = "$reportDir\codex-report-$((Get-Date).ToString('yyyyMMdd-HHmmss')).html"
$html | Out-File $htmlPath -Encoding UTF8
Write-Host "Report generated: $htmlPath"
