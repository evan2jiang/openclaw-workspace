# SHARED.md — 跨 Agent 信息同步中枢 v2.0

> **所有 Agent 启动时必读，完成核心任务后写回各自区块。**  
> **主 Agent（main）负责维护此文件，各子 Agent 仅写自己负责的区域。**
> **v2.0 新增: KAIROS 风格 `<tick>` 心跳协议，各 Agent 主动巡逻汇报。**

---

## 📌 系统状态（主 Agent 维护）

| 指标 | 值 | 更新时间 |
|------|-----|---------|
| 系统健康状态 | 🟢 正常 | 2026-04-01 |
| 最后心跳时间 | 2026-04-01 11:13（⚫ 失联: 18:14检测到已超过7小时无更新） |
| `<tick>` 代际 | Gen-14 | 2026-04-01 |
| 活跃子 Agent | 2 | — |
| 当前执行任务数 | 4 | — |
| Feature Flags | 见 FEATURE_FLAGS.md | — |

---

## 💓 KAIROS 风格 `<tick>` 心跳协议

> 借鉴 Claude Code KAIROS：每个 Agent 是一个"巡逻节点"，定期 `<tick>` 汇报状态。
> **不同于被动等待指令：每个 Agent 主动巡逻自己的职责范围，有事主动报告。**

### `<tick>` 协议规则

```
每个 Agent 的心跳格式（在"各 Agent 回写区"更新）：

[最后tick时间] | [状态: 巡逻中/空闲/忙碌/离线] | [本轮发现]
```

### Agent 心跳级别

| 级别 | 定义 | 汇报频率 |
|------|------|---------|
| **L1 巡逻** | 快速检查自己职责，有异常才报告 | 每 `<tick>`（30 分钟） |
| **L2 汇报** | 检查 + 汇总本周趋势，每周汇报 | 每天 17:00 |
| **L3 紧急** | 发现严重问题，立即标记并通知 | 实时 |

### 巡逻职责分配

| Agent | 巡逻职责 | 异常阈值 |
|------|---------|---------|
| main | 全局协调、心跳引擎、记忆整理 | 任何检查失败 |
| audio-fusion | Pipeline 链路健康、各模块集成状态 | 模块停滞 >1h |
| paper-analyzer | 论文分析队列、Zotero 同步 | 队列积压 >3 |
| daily-reporter | 每日简报、飞书文档更新 | 报告未生成 |
| beamforming-tasks | 波束形成模块进度 | 进度停滞 >2h |
| tech-advisor | 技术咨询队列 | 咨询未回复 >4h |

### 心跳超时处理

```
Agent 心跳超时 → 在 SHARED.md 标记为"⚫ 离线"
  ↓
超过 4 小时无心跳 → 主 Agent 重试唤醒
  ↓
超过 8 小时 → 写入异常记录，主动通知 Evan
```

---

## 👤 用户上下文（主 Agent 维护）

- **用户**: Evan（蒋元武）
- **时区**: Asia/Shanghai
- **主要方向**: 音频研发（麦克风阵列、DSP、语音增强）
- **当前项目**: 波束形成模块开发
- **活跃会话**: main, audio-fusion

---

## 📋 任务池（所有 Agent 读写）

### 待处理任务
| 任务ID | 类型 | 描述 | 负责人 | 优先级 | 巡逻关注 |
|--------|------|------|--------|--------|---------|
| T001 | 开发 | SE: QMF滤波器修复 + MMSE增强 | Evan | P0 | bf-expert |
| T002 | 开发 | Echo: NLMS线性AEC确认 + DCCRN网络 | Evan | P0 | aec-expert |
| T003 | 开发 | SSL: GCC-PHAT验证 + SRP-PHAT测试 | Evan | P0 | ssl-expert |
| T004 | 开发 | VAD: Pipeline集成准备 (Day 5) | Evan | P1 | vad-expert |
| T005 | 开发 | SE: DNS Challenge数据 + SubbandNet训练 | Evan | P1 | se-expert |
| T006 | 开发 | ASR: 基础框架 + KWS接口设计 | Evan | P2 | kws-expert |
| T007 | 文档 | 更新飞书两周规划文档（每日同步） | AI助理 | P1 | daily-reporter |
| T008 | Pipeline | 音频融合: Pipeline骨架 + 接口规范 | Audio-Fusion | P0 | audio-fusion |
| T009 | Pipeline | 音频融合: SSL→BF 串联 | Audio-Fusion | P0 | audio-fusion |
| T010 | Pipeline | 音频融合: BF→AEC→VAD 串联 | Audio-Fusion | P0 | audio-fusion |
| T011 | Pipeline | 音频融合: VAD→SE→KWS 全链路打通 | Audio-Fusion | P0 | audio-fusion |
| T012 | Pipeline | 音频融合: AEC 深度集成 | Audio-Fusion | P1 | audio-fusion |

### 进行中任务
| 任务ID | 类型 | 描述 | 负责人 | 开始时间 | 状态 |
|--------|------|------|--------|---------|------|
| T001 | 开发 | SE: QMF滤波器修复 | Evan | 2026-03-31 | 🔄 |
| T002 | 开发 | Echo: NLMS Bug修复 | Evan | 2026-03-31 | 🔄 |
| T003 | 开发 | SSL: GCC-PHAT验证 | Evan | 2026-03-31 | 🔄 |

### 已完成任务
| 任务ID | 类型 | 描述 | 负责人 | 完成时间 |
|--------|------|------|--------|---------|
| — | BF | 波束形成模块 | Evan | 2026-03-28 |
| — | KWS | 关键词唤醒模块 | Evan | 2026-03-28 |
| — | VAD | Day 1-3 开发 | Evan | 2026-03-30 |

---

## 💓 各 Agent 回写区（`<tick>` 巡逻报告）

### 🔬 paper-analyzer 回写区
```
[最后tick] 2026-04-01 10:00 | 巡逻中 | 状态: L1
最近分析: —
待处理队列: 0
本轮发现: 无异常
```

### 📊 daily-reporter 回写区
```
[最后tick] 2026-04-01 10:00 | 巡逻中 | 状态: L1
最近报告: —
待处理: 无
本轮发现: 无异常
```

### 📥 paper-downloader 回写区
```
[最后tick] 2026-04-01 10:00 | 巡逻中 | 状态: L1
最近下载: —
下载队列: 0
本轮发现: 无异常
```

### 🛠️ tech-advisor 回写区
```
[最后tick] 2026-04-01 10:00 | 巡逻中 | 状态: L1
最近咨询: —
本轮发现: 无异常
```

### 🎯 audio-project-researcher 回写区
```
[最后tick] 2026-04-01 10:00 | 巡逻中 | 状态: L1
最近调研: —
本轮发现: 无异常
```

### 🏗️ audio-fusion 回写区（L2 汇报 Agent）
```
[最后tick] 2026-04-01 10:00 | 巡逻中 | 状态: L1
Pipeline状态: 🟢 正常
模块集成进度: SSL→BF 串联中
链路健康: 4/6 模块在线
本轮发现: 无异常
```

### 📈 beamforming-tasks 回写区
```
[最后tick] 2026-04-01 10:00 | 巡逻中 | 状态: L1
模块: 波束形成
进度状态: 🟢 正常
最新报告: —
本轮发现: 无异常
```

---

## 🔗 Agent 目录（主 Agent 维护）

| Agent ID | 角色 | Workspace 路径 | 状态 | 巡逻级别 |
|----------|------|---------------|------|---------|
| main | 协调者/KAIROS核心 | ~/.openclaw/workspace | 活跃 | L1+L2 |
| audio-fusion | Pipeline协调 | ~/audio-projects/agent-system/agents/audio-fusion | 活跃 | L2 |
| paper-analyzer | 论文分析 | ~/.openclaw/workspace/agent-system/agents/paper-analyzer | 可用 | L1 |
| daily-reporter | 每日简报 | ~/.openclaw/workspace/agent-system/agents/daily-reporter | 可用 | L1 |
| paper-downloader | 论文下载 | ~/.openclaw/workspace/agent-system/agents/paper-downloader | 可用 | L1 |
| tech-advisor | 技术咨询 | ~/.openclaw/workspace/agent-system/agents/tech-advisor | 可用 | L1 |
| audio-project-researcher | 项目调研 | ~/.openclaw/workspace/agent-system/agents/audio-project-researcher | 可用 | L1 |
| bf-expert | 波束形成专家 | ~/.openclaw/agents/bf-expert | 活跃 | L1 |
| aec-expert | 回声消除专家 | ~/.openclaw/agents/aec-expert | 活跃 | L1 |
| vad-expert | VAD专家 | ~/.openclaw/agents/vad-expert | 活跃 | L1 |
| se-expert | 语音增强专家 | ~/.openclaw/agents/se-expert | 活跃 | L1 |
| kws-expert | 关键词唤醒专家 | ~/.openclaw/agents/kws-expert | 活跃 | L1 |
| ssl-expert | 声源定位专家 | ~/.openclaw/agents/ssl-expert | 活跃 | L1 |

---

## ⚠️ 异常记录

| 时间 | 来源 | 异常类型 | 描述 | 状态 |
|------|------|---------|------|------|
| — | — | — | — | — |

---

## 📁 相关文件索引

| 文件 | 作用 |
|------|------|
| `FEATURE_FLAGS.md` | 功能开关注册表 |
| `TELEMETRY.md` | 轻量遥测数据 |
| `heartbeat-engine.sh` | 心跳引擎脚本（`scripts/` 目录） |
| `health-logs/YYYY-MM-DD.md` | 每日健康日志 |
| `pending_actions.txt` | 待处理动作队列（heartbeat-engine 写入） |

---

## 🔄 同步规则 v2.0

1. **启动同步**: 每个 Agent 启动时读取 SHARED.md，更新"最后tick时间"
2. **`<tick>` 巡逻**: 每 30 分钟由 heartbeat-engine.sh 驱动，各 Agent 汇报 L1 状态
3. **任务开始**: Agent 抢任务前先在"进行中任务"区登记，完成后移到"已完成"
4. **异常上报**: Agent 发现异常时立即写入"异常记录"区 + `pending_actions.txt`
5. **L2 汇报**: 每天 17:00 各 Agent 汇总本周趋势，主 Agent 更新 MEMORY.md
6. **超时处理**: Agent 超过 4 小时无心跳 → 标记离线；超过 8 小时 → 通知 Evan

---

## 🚀 Feature Flags（详见 FEATURE_FLAGS.md）

当前活跃功能：
- `telemetry` — 轻量遥测
- `dream_task` — 主动记忆整理
- `github_trending_auto` — GitHub Trending 自动同步
- `beamforming_monitor` — 波束形成进度自动监控
- `auto_memory_consolidation` — 自动记忆整固

---

*最后更新: 2026-04-01 | Pipeline两周规划: https://www.feishu.cn/docx/XR6EdYDo1o5ICLxl9VwcRvq6nyd*
