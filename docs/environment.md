# 环境配置

## 环境变量

| 变量名 | 说明 | 默认值 |
| --- | --- | --- |
| `CODEX_HOME` | Codex 根目录 | `%USERPROFILE%\.codex` |
| `CODEX_CONFIG_DIR` | 配置目录 | `%CODEX_HOME%\config` |
| `CODEX_LOG_LEVEL` | 日志级别 | `info` |
| `CODEX_TEMP_DIR` | 临时文件目录 | `%CODEX_HOME%\tmp` |

## 代理配置

```powershell
# HTTP 代理
$env:HTTP_PROXY = "http://proxy.example.com:8080"
$env:HTTPS_PROXY = "http://proxy.example.com:8080"

# 设置到 Codex 配置
codex config set http_proxy http://proxy.example.com:8080
codex config set https_proxy http://proxy.example.com:8080
```

## 语言与区域

```powershell
# 设置系统语言为 UTF-8 (推荐)
$env:CODEX_LOCALE = "zh-CN"
```
