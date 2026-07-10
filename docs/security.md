# 安全策略

## API 密钥安全

### 最佳实践

- **不要将 API Key 硬编码在脚本中**
- **使用环境变量存储敏感信息**
  ```powershell
  $env:CODEX_API_KEY = "sk-..."
  codex config set api_key $env:CODEX_API_KEY
  ```
- **定期轮换 API Key**
- **最小权限原则**：仅授予必要的 API 权限

### 密钥文件保护

```powershell
# 加密配置文件 (Windows)
$configPath = "$env:USERPROFILE\.codex\config\api.json"
if (Test-Path $configPath) {
    # 使用 DPAPI 加密
    $content = Get-Content $configPath -Raw | ConvertTo-SecureString -AsPlainText -Force
    $content | ConvertFrom-SecureString | Out-File "$configPath.encrypted"
}
```

## 文件系统安全

### 配置文件权限

```powershell
# 确保只有当前用户可访问 .codex 目录
Icacls "$env:USERPROFILE\.codex" /inheritance:r
Icacls "$env:USERPROFILE\.codex" /grant "$env:USERNAME:(OI)(CI)F"
Icacls "$env:USERPROFILE\.codex" /remove "BUILTIN\Users"
```

### 网络访问控制

- Sandbox 默认限制网络访问
- MCP 服务应绑定到 localhost
- 使用防火墙限制出站连接

## 审计日志

```powershell
# 启用审计日志
codex config set audit_logging true

# 查看审计日志
Get-Content "$env:USERPROFILE\.codex\logs\audit.log" -Tail 50
```
