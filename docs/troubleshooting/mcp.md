# MCP 故障

## 常见错误

### MCP 服务连接超时

**原因：** MCP 服务进程异常或配置错误

**处理步骤：**

1. **检查 MCP 配置**
   ```powershell
   Get-Content "$env:USERPROFILE\.codex\config\mcp.json" -Raw | ConvertFrom-Json
   ```

2. **重启 MCP 服务**
   ```powershell
   codex mcp restart
   ```

3. **检查端口占用**
   ```powershell
   netstat -ano | findstr :<port>
   ```

4. **查看 MCP 日志**
   ```powershell
   Get-Content "$env:USERPROFILE\.codex\logs\mcp.log" -Tail 50
   ```

### MCP 工具调用失败

**原因：** MCP 服务器工具注册异常

**处理：** 重新注册 MCP 工具
```powershell
codex mcp register --all
```
