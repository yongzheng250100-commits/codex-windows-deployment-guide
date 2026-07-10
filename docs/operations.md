# 运维操作

## 日常运维

### 健康检查

```powershell
# 每日 / 每周执行
.\tools\CodexHealthCheck.ps1
```

### 配置备份

```powershell
# 定期备份 .codex 配置
.\tools\CodexBackup.ps1

# 建议备份频率：每周一次
```

### 日志管理

```powershell
# 查看 Codex 日志
Get-Content "$env:USERPROFILE\.codex\logs\codex.log" -Tail 100

# 日志轮转（保留最近 7 天）
Get-ChildItem "$env:USERPROFILE\.codex\logs\*.log" |
    Where-Object { $_.LastWriteTime -lt (Get-Date).AddDays(-7) } |
    Remove-Item
```

### 磁盘空间清理

```powershell
# 清理缓存
Remove-Item "$env:USERPROFILE\.codex\cache\*" -Recurse -Force -ErrorAction SilentlyContinue

# 清理临时文件
Remove-Item "$env:USERPROFILE\.codex\tmp\*" -Recurse -Force -ErrorAction SilentlyContinue
```

## 备份恢复策略

### 备份计划

| 频率 | 备份内容 | 保留策略 |
| --- | --- | --- |
| 每日 | 日志文件 | 7 天 |
| 每周 | .codex 完整配置 | 4 周 |
| 每月 | 全量快照 | 12 个月 |

### 恢复步骤

```powershell
# 1. 定位最近的备份
Get-ChildItem ".\backup\codex-*" | Sort-Object Name -Descending | Select-Object -First 1

# 2. 恢复配置
Copy-Item .\backup\codex-<日期> "$env:USERPROFILE\.codex" -Recurse -Force

# 3. 运行修复
.\tools\CodexRepair.ps1

# 4. 验证恢复
.\tools\CodexHealthCheck.ps1
```
