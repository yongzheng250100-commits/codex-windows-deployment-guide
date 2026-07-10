# API 故障

## 常见错误

### 401 Unauthorized

**原因：** API Key 无效或过期

**处理：**
```powershell
# 检查当前 API Key
codex config get api_key

# 重新设置 API Key
codex config set api_key YOUR_NEW_API_KEY
```

### 429 Rate Limit

**原因：** 超过 API 速率限制

**处理：**
- 等待限流窗口重置
- 检查用量配额
- 升级套餐或联系管理员

### 500 Internal Server Error

**原因：** OpenAI 服务端异常

**处理：**
- 检查 [OpenAI Status](https://status.openai.com)
- 等待服务恢复
- 启用重试机制
