# 配置管理

## 配置文件结构

```
%USERPROFILE%\.codex\
├── config\
│   ├── sandbox.json      # Sandbox 配置
│   ├── mcp.json          # MCP 服务配置
│   ├── api.json          # API 凭证配置
│   └── settings.json     # 通用设置
├── plugins\              # 插件目录
├── cache\                # 缓存目录
├── logs\                 # 日志目录
└── tmp\                  # 临时文件
```

## 常用配置命令

```powershell
# 查看所有配置
codex config list

# 设置配置项
codex config set <key> <value>

# 获取配置项
codex config get <key>

# 删除配置项
codex config delete <key>
```

## sandbox.json 示例

```json
{
  "enabled": true,
  "timeout": 30000,
  "allowed_modules": ["fs", "path", "os"],
  "memory_limit_mb": 512,
  "network_access": "restricted"
}
```

## mcp.json 示例

```json
{
  "servers": {
    "filesystem": {
      "command": "npx",
      "args": ["-y", "@modelcontextprotocol/server-filesystem"],
      "env": {}
    }
  }
}
```
