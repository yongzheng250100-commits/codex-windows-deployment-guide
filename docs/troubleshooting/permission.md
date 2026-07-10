# 权限问题

## 常见权限故障

### .codex 目录权限不足

**症状：** Codex 无法读写配置文件

**处理：**
```powershell
# 检查目录所有者
Get-Acl "$env:USERPROFILE\.codex" | Format-List

# 修复权限
Takeown /F "$env:USERPROFILE\.codex" /R
Icacls "$env:USERPROFILE\.codex" /grant "$env:USERNAME:(OI)(CI)F" /T
```

### 脚本执行策略

**症状：** PowerShell 脚本无法运行

**处理：**
```powershell
# 查看执行策略
Get-ExecutionPolicy

# 设置为允许本地脚本
Set-ExecutionPolicy RemoteSigned -Scope CurrentUser
```

### 文件权限不足

**处理：**
```powershell
# 检查文件权限
Get-Acl ".\tools\CodexHealthCheck.ps1"

# 修复文件权限
Unblock-File ".\tools\*.ps1"
```
