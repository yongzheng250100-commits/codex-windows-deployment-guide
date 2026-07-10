# Sandbox 故障

## 常见错误

### "The MCP app sandbox failed to load"

**原因：** Sandbox 配置损坏或依赖缺失

**处理步骤：**

1. **运行修复工具**
   ```powershell
   .\tools\CodexRepair.ps1
   ```

2. **检查 Sandbox 配置**
   ```powershell
   Get-Content "$env:USERPROFILE\.codex\config\sandbox.json" -Raw | ConvertFrom-Json
   ```

3. **重置 Sandbox**
   ```powershell
   codex sandbox reset
   ```

4. **检查 Node.js 版本**
   ```powershell
   node --version
   # 要求 >= 18
   ```

## 预防措施

- 定期运行健康检查
- 保持 Node.js 和依赖更新
- 避免手动修改 sandbox.json
