# TELEMETRY.md — 轻量遥测数据

> **设计原则**: 借鉴 Claude Code 的遥测理念，但做减法
> - ✅ Claude Code 追踪环境指纹、文件操作、用户行为（无法退出）
> - ❌ OpenClaw 的遥测：仅追踪系统健康指标（opt-in，可关闭）
> - **目标**: 帮助 Evan 优化工作流，不追踪隐私

---

## 📊 追踪指标

### 1. 心跳执行记录
- 每次 `<tick>` 心跳的时间戳
- 执行耗时
- 各检查结果（OK / WARN / ERROR / SKIP）

### 2. 工具使用频率（匿名）
- 各 subagent 被调用的次数
- 各 skill 被触发的次数
- 任务完成率

### 3. 系统健康趋势
- 每次心跳的健康状态
- 异常事件频率
- 磁盘空间趋势

### 4. Token 消耗趋势（可选）
- 如有 session_status 数据，记录每次的 token 消耗
- 帮助发现异常消耗

---

## 🚫 不追踪的内容

```
❌ 具体的文件路径或文件名
❌ 用户消息内容
❌ 代码或项目内容
❌ 用户的隐私信息
❌ API keys 或 token
```

---

## 📁 数据格式

```markdown
## 心跳记录 1743532800
- timestamp: 1743532800
- datetime: 2026-04-01 10:00
- session_count: 3
- system_health: ok
- checks:
  - github_trending: ok
  - beamforming: ok
  - agent_heartbeats: ok
  - feishu_sync: ok
```

---

## 🔧 控制

| 环境变量 / Feature Flag | 作用 |
|-------------------------|------|
| `TELEMETRY=off` | 完全关闭遥测 |
| `FEATURE_FLAGS.md` 中的 `telemetry disabled` | 单方面禁用遥测 |
| `telemetry detailed` | 开启详细模式（含 token 消耗） |

---

## 📈 使用方式

遥测数据由 `heartbeat-engine.sh` 自动写入，
由主 Agent（main）定期分析：

- **每周**: 回顾异常事件频率，调整健康检查规则
- **每月**: 分析工具使用频率，优化 subagent 调度
- **按需**: Evan 可以随时询问"上周我的工作流有什么规律"

---

*最后更新: 2026-04-01*

## 心跳记录 1775013212
- timestamp: 1775013212
- datetime: 2026-04-01 11:13
- session_count: 0
- system_health: ok
