# Codex Desktop Environment Check Script

Write-Host "=== Codex Environment Check ==="

Get-AppxPackage *Codex*

Write-Host "`n=== Codex Config ==="
dir "$env:USERPROFILE\.codex"

Write-Host "`n=== Network Ports ==="
netstat -ano

Write-Host "`n=== WSL Status ==="
wsl --status
