# 模型限制

## 常见限制类型

### Token 限制

| 模型 | 最大 Token | 适用场景 |
| --- | --- | --- |
| GPT-4o | 128K | 复杂任务、长文档 |
| GPT-4o-mini | 128K | 简单任务、快速响应 |

### 速率限制 (RPM / TPM)

- RPM: Requests Per Minute
- TPM: Tokens Per Minute

**超出限制时的处理：**

1. **等待重置**
   ```powershell
   # 查看当前速率限制状态
   codex config get rate_limit_status
   ```

2. **优化请求**
   - 减少并发请求数
   - 缩短输入上下文
   - 使用更高效的模型 (如 GPT-4o-mini)

3. **配额升级**
   - 联系管理员提升配额
   - 升级到更高 tier
