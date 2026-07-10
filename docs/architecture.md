# 架构说明

## 系统组件图

```mermaid
flowchart TB
    subgraph "用户层"
        A[Windows 用户]
        B[终端/PowerShell]
    end

    subgraph "Codex Desktop"
        C[Codex CLI]
        D[Agent Runtime]
        E[Sandbox 引擎]
        F[MCP 网关]
    end

    subgraph "配置层"
        G[.codex 配置目录]
        H[Sandbox 配置]
        I[MCP 配置]
        J[API 配置]
    end

    subgraph "外部服务"
        K[GitHub / Git]
        L[OpenAI API]
        M[第三方 MCP 服务]
    end

    A --> C
    B --> C
    C --> D
    D --> E
    D --> F
    D --> G
    E --> H
    F --> I
    F --> M
    C --> K
    C --> L
    G --> J
```

## 组件职责

| 组件 | 职责 |
| --- | --- |
| **Codex CLI** | 命令行入口，任务调度与分发 |
| **Agent Runtime** | AI Agent 运行引擎，上下文管理 |
| **Sandbox 引擎** | 安全沙箱，代码执行隔离 |
| **MCP 网关** | MCP 服务代理与协议转换 |
| **.codex 配置** | 本地持久化配置存储 |

## 数据流

```
用户输入 → Codex CLI → Agent Runtime → Sandbox/MCP → 结果返回
                              ↓
                         .codex 配置读写
                              ↓
                         GitHub/API 通信
```
