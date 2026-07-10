# Codex Desktop Windows 企业级部署与故障恢复知识库 V4.0

> 企业级 Codex Desktop 部署、运维与故障恢复知识库
> 从个人部署手册升级为企业 AI 开发环境运维知识库

## 目录结构

```
codex-windows-deployment-guide/
├── README.md                    # 本文件
├── index.md                     # 知识库首页
├── _config.yml                  # GitHub Pages 配置
├── .github/workflows/pages.yml  # 自动部署
├── tools/
│   ├── CodexHealthCheck.ps1     # 健康检查工具
│   ├── CodexRepair.ps1          # 自动修复工具
│   ├── CodexBackup.ps1          # 配置备份工具
│   └── GenerateReport.ps1       # 报告生成工具
├── docs/
│   ├── index.md                 # 文档中心
│   ├── architecture.md          # 架构说明
│   ├── deployment.md            # 部署指南
│   ├── environment.md           # 环境配置
│   ├── configuration.md         # 配置管理
│   ├── troubleshooting/
│   │   ├── index.md             # 故障分类表
│   │   ├── sandbox.md           # Sandbox 故障
│   │   ├── mcp.md               # MCP 故障
│   │   ├── api.md               # API 故障
│   │   ├── network.md           # 网络故障
│   │   ├── model.md             # 模型限制
│   │   └── permission.md        # 权限问题
│   ├── operations.md            # 运维操作
│   ├── security.md              # 安全策略
│   ├── faq.md                   # FAQ 企业版
│   └── changelog.md             # 变更日志
└── reports/
    └── .gitkeep                 # 报告输出目录

```

## 核心功能

| 能力             | 状态 |
| ---------------- | ---- |
| 在线知识库       | ✅   |
| 自动发布         | ✅   |
| 一键安装         | ✅   |
| 健康检查         | ✅   |
| 自动修复         | ✅   |
| 配置备份         | ✅   |
| 故障分类         | ✅   |
| 架构图           | ✅   |
| 企业运维模式     | ✅   |

## 快速开始

```powershell
# 健康检查
.\tools\CodexHealthCheck.ps1

# 自动修复
.\tools\CodexRepair.ps1

# 配置备份
.\tools\CodexBackup.ps1

# 生成报告
.\tools\GenerateReport.ps1
```
