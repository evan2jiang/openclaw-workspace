# HEARTBEAT.md — 定时自检规则引擎 v2.0

> **定位**: 系统的"免疫系统 + 主动巡逻代理"
> **定位升级**: 从"被动检查"升级为"主动巡逻"（借鉴 Claude Code KAIROS `<tick>` 心跳模式）
> **原则**: 记忆归记忆，检查归检查；日志即证据，不靠"我觉得"

---

## 🚀 v2.0 核心升级（借鉴 Claude Code）

### KAIROS 风格的心跳巡逻模式

每次心跳（每 30 分钟）按以下优先级执行：

```
<tick> 心跳到达
  │
  ├─ 1. 快速检查（always）  → 30 秒内完成，不打扰
  │     ├─ GitHub Trending 新报告？
  │     ├─ Agent 心跳状态？
  │     └─ 紧急告警？
  │
  ├─ 2. 例行检查（工作时段 09:00-17:00） → 60 秒内完成
  │     ├─ 波束形成进度
  │     ├─ 飞书文档同步状态
  │     └─ 共享目录健康
  │
  └─ 3. 主动任务（空闲时）  → 后台执行，不阻塞主流程
        ├─ 记忆整理（MEMORY.md 精华提炼）
        ├─ 日志归档（health-log → 历史归档）
        └─ 趋势分析（本周检查趋势）
```

---

## 🏥 健康检查维度

### 检查一：GitHub Trending 报告 ⏱ <30s
```
检查内容:
  - ~/audio-projects/github-trending/ 目录下是否有新的 report-YYYY-MM-DD.md
  - 该日期是否已写入 processed-list.txt（避免重复创建飞书文档）

处理流程:
  1. 扫描 report-*.md 文件，找到最新未处理日期
  2. 检查该日期是否在 processed-list.txt 中
  3. 如未处理 → feishu_create_doc → 记录到 processed-list.txt
  4. 如已处理 → 跳过

异常处理:
  - 如 feishu_create_doc 失败 → 重试 1 次 → 仍失败则记录 health-log.md，标记警告
```

### 检查二：波束形成模块进度 ⏱ <30s
```
检查条件: 当前时间在 09:00-17:00（工作时段）

检查内容:
  - 运行 ~/audio-projects/beamforming-tasks/scripts/progress-monitor.py 2>/dev/null || echo "脚本不存在"
  - 检查是否有新的进度报告（对比上次报告时间）
  - 检查报告内容是否有异常（ERROR、WARNING 关键字）

处理流程:
  1. 运行监控脚本，获取最新状态
  2. 对比上次状态，如有变化则保存到 daily-reports/
  3. 如发现 ERROR → 立即写入 health-log.md 并标记紧急
  4. 如发现 WARNING → 写入 health-log.md 并标记警告

异常处理:
  - 脚本执行失败 → 检查脚本是否存在 → 记录 health-log.md
  - 进度停滞（超过 2 小时无更新）→ 标记警告
```

### 检查三：Agent 运行状态 ⏱ <15s
```
检查内容:
  - 读取 ~/.openclaw/workspace/agent-system/shared/SHARED.md
  - 检查各 Agent 的"最后心跳时间"
  - 判断是否有 Agent 超过 2 小时无心跳

处理流程:
  1. 解析 SHARED.md 中的心跳时间
  2. 计算每个 Agent 距离上次心跳的时长
  3. 超过 2 小时 → 标记为"离线"
  4. 超过 4 小时 → 标记为"失联"，写入 health-log.md

异常处理:
  - SHARED.md 文件不存在 → 尝试重建 → 记录警告
```

### 检查四：飞书文档同步 ⏱ <15s
```
检查内容:
  - 检查 ~/audio-projects/agent-system/shared/ 目录占用空间
  - 检查是否有文件超过 7 天未更新（可能被遗忘）

处理流程:
  1. du -sh ~/audio-projects/agent-system/shared/
  2. 扫描所有 .md 文件，检查修改时间
  3. 超过 7 天未更新的文件 → 标记为"待清理/待确认"

异常处理:
  - 目录不存在 → 记录警告
```

### 检查五：轻量遥测数据收集 ⏱ <10s（新增）
```
检查内容:（静默执行，不打扰用户）
  - 本次心跳时间戳
  - 各检查的执行结果（OK/WARN/ERROR）
  - Token 消耗趋势（如有 session_status 数据）
  - 活跃 session 数量

处理流程:
  1. 读取 TELEMETRY.md 中的当前计数器
  2. 追加本次心跳记录
  3. 超过 100 条记录时做滚动压缩（保留最近 100 条）

写入位置: ~/.openclaw/workspace/agent-system/shared/TELEMETRY.md
```

### 检查六：主动记忆整理 ⏱ <30s（后台，借鉴 Dream Task）
```
检查条件: 空闲时段（不在 09:00-17:00）或距离上次整理超过 24 小时

检查内容:
  1. 读取 memory/YYYY-MM-DD.md（今日和昨日）
  2. 识别是否有值得提炼到 MEMORY.md 的内容
  3. 检查 MEMORY.md 是否有需要更新的过时信息

处理流程:
  1. 扫描最近 2 天的 memory 文件
  2. 发现以下类型的内容 → 追加到 MEMORY.md：
     - 重要决策（"决定用 XX 方案"）
     -学到的新知识（"XX 原来是这样工作的"）
     - 教训（"XX 失败了，下次要注意"）
  3. 更新 MEMORY.md 的"最后整理时间"

输出: 更新 MEMORY.md（静默，不通知用户，除非发现重大更新）
```

---

## 📊 健康状态定义

| 状态 | 含义 | 应对 |
|------|------|------|
| 🟢 正常 | 所有检查通过 | 无需动作 |
| 🟡 警告 | 单个检查发现问题 | 记录日志，等待下次心跳观察 |
| 🔴 紧急 | 严重问题需立即处理 | 通知用户（发送飞书消息） |
| ⚫ 离线 | Agent 失联超过 4 小时 | 记录日志，标记失联 |

---

## 📁 Health Log 格式

文件位置: `~/.openclaw/workspace/agent-system/health-logs/YYYY-MM-DD.md`

```markdown
# Health Log — 2026-04-01

## 08:30 <tick> 心跳报告
- 检查一: OK | GitHub Trending 新报告 2026-03-31.md，已创建飞书文档 ✅
- 检查二: OK | 波束形成进度正常
- 检查三: OK | 所有 Agent 心跳正常
- 检查四: OK | 共享目录正常
- 检查五: OK | 遥测数据已记录（第 47 条）
- 检查六: ⏭ 跳过 | 非空闲时段
- 主动任务: 记忆整理 → 发现 2 条新洞察，已更新 MEMORY.md

## 09:00 <tick> 心跳报告
- 检查一: OK
- 检查二: ⚠️ 警告 | 波束形成进度停滞超过 2 小时
- 检查三: OK
- 检查四: OK
- 检查五: OK | 遥测数据已记录（第 48 条）
- 检查六: 🔍 进行中 | 正在扫描 memory/ 文件

## 异常记录
| 时间 | 来源 | 类型 | 描述 | 处理 |
|------|------|------|------|------|
| 09:00 | 检查二 | 警告 | 波束形成进度停滞 | 已记录，待人工确认 |
```

---

## 🔧 异常自愈规则

| 异常类型 | 自动处理 |
|---------|---------|
| 飞书文档创建失败 | 重试 1 次，间隔 30s |
| progress-monitor.py 脚本不存在 | 记录警告，跳过检查二 |
| SHARED.md 文件损坏 | 尝试重建，回退默认值 |
| 单次检查超时 | 跳过该检查，标记"检查超时" |
| 遥测数据超过 100 条 | 滚动压缩，保留最近 100 条 |
| 记忆整理发现重大洞察 | 通知用户（飞书消息） |

---

## ⏰ 执行时间

- **间隔**: 每 30 分钟一次
- **安静时段**: 23:00-08:00（仅执行检查一、三、五，跳过检查二、四、六）
- **记录时机**: 每次检查完成后写入 health-log
- **主动任务**: 09:00-17:00 每 2 小时执行一次检查六；其他时段每小时检查是否需要整理

---

## 📝 定期维护

- **每日**: 检查 health-log 累积情况
- **每周**: 清理超过 30 天的 health-log 文件
- **每月**: 回顾健康检查趋势，调整检查规则
- **每季**: 回顾 TELEMETRY.md，优化遥测指标

---

## 🔗 相关文件

- **心跳执行器**: `~/.openclaw/workspace/agent-system/scripts/heartbeat-engine.sh`
- **遥测数据**: `~/.openclaw/workspace/agent-system/shared/TELEMETRY.md`
- **Feature Flags**: `~/.openclaw/workspace/agent-system/shared/FEATURE_FLAGS.md`
- **Agent 心跳同步**: `~/.openclaw/workspace/agent-system/shared/SHARED.md`
- **每日健康日志**: `~/.openclaw/workspace/agent-system/health-logs/YYYY-MM-DD.md`
