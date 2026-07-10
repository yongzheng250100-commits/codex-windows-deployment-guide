# FAQ 企业版

## Q1: Codex 无法启动？

**检查：**
- Windows 版本是否符合要求（Win10 20H2+）
- 网络连接是否正常
- 用户权限是否足够
- `.codex` 配置是否损坏

**处理：**
```powershell
.\tools\CodexHealthCheck.ps1
.\tools\CodexRepair.ps1
```

## Q2: Sandbox 报错 "The MCP app sandbox failed to load"？

**处理：**
```powershell
.\tools\CodexRepair.ps1
codex sandbox reset
```

## Q3: GitHub Pages 不更新？

**检查：**
- GitHub Actions 是否运行成功
- `pages build and deployment` 状态
- 确认推送到 `main` 分支

## Q4: API Key 泄露了怎么办？

**处理：**
1. 立即在 OpenAI Dashboard 撤销旧的 API Key
2. 生成新的 API Key
3. 更新本地配置
4. 检查是否有未授权调用

## Q5: 如何升级 Codex CLI？

```powershell
npm update -g @openai/codex
```

## Q6: 日志文件太大？

```powershell
# 手动清理
.\tools\CodexRepair.ps1

# 设置日志级别减少输出
codex config set log_level warn
```
