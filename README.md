# openclaw-workspace

OpenClaw 工作区配置与多 Agent 系统的仓库快照。

## 简介

本仓库保存 OpenClaw 运行所需的身份、记忆、工具与协作规范等配置文件，以及 Agent 系统的目录骨架，用于在不同环境之间同步工作区定义。

## 目录结构

| 文件 / 目录 | 说明 |
| --- | --- |
| `AGENTS.md` | Agent 协作规范 |
| `BOOTSTRAP.md` | 初始化引导 |
| `HEARTBEAT.md` | 健康检查机制 |
| `IDENTITY.md` | 身份定义 |
| `MEMORY.md` | 长期记忆记录 |
| `SOUL.md` | 行为准则 / 风格定义 |
| `TOOLS.md` | 工具清单与用法 |
| `USER.md` | 用户偏好与上下文 |
| `agent-system/` | 多 Agent 系统：`agents/`、`docs/`、`scripts/`、`shared/`、`health-logs/` |

## 技术栈

- Shell 脚本 / Markdown 配置

## 状态

- 默认分支：`main`
- 本仓库为工作区配置快照，具体运行环境以本地 OpenClaw 实例为准。

## 许可证

暂未指定。
