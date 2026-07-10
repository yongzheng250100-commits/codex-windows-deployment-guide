# 部署指南

## 系统要求

| 项目 | 最低要求 | 推荐配置 |
| --- | --- | --- |
| Windows 版本 | Windows 10 20H2 | Windows 11 / Windows Server 2022 |
| PowerShell | 5.1 | PowerShell 7+ |
| 内存 | 8 GB | 16 GB+ |
| 磁盘空间 | 5 GB | 20 GB+ |
| 网络 | 互联网连接 | 稳定宽带 |

## 安装步骤

### 1. 安装 PowerShell 7

```powershell
# 查看当前版本
$PSVersionTable.PSVersion

# 下载并安装 PowerShell 7 (推荐 winget)
winget install Microsoft.PowerShell
```

### 2. 安装 Codex CLI

```powershell
# 使用 npm 安装
npm install -g @openai/codex

# 验证安装
codex --version
```

### 3. 初始化配置

```powershell
# 首次运行会自动创建 .codex 目录
codex init

# 验证配置目录
Test-Path "$env:USERPROFILE\.codex"
```

### 4. 配置 API 密钥

```powershell
# 设置 OpenAI API Key
codex config set api_key YOUR_API_KEY

# 验证配置
codex config list
```

### 5. 验证部署

```powershell
# 运行健康检查
.\tools\CodexHealthCheck.ps1
```
