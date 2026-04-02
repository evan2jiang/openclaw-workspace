# Agent 任务超时配置参考
# 位置: ~/audio-projects/agent-system/docs/TASK-TIMEOUT.md

> 根据任务类型配置不同的 timeout，避免无谓等待或过早中断

---

## 📊 超时配置表

| 任务类型 | Agent | 建议超时 | 理由 |
|---------|-------|---------|------|
| **论文分析** | paper-analyzer | 180s | 多文件操作、公式解析、图片分析 |
| **论文下载** | paper-downloader | 90s | 网络请求，3-4个并行URL |
| **每日简报** | daily-reporter | 120s | 固定格式，执行速度快 |
| **技术咨询** | tech-advisor | 180s | 多轮推理讨论 |
| **项目调研** | audio-project-researcher | 240s | GitHub API + README分析 |
| **代码审查** | (临时agent) | 120s | 代码阅读+分析 |
| **Bug分析** | (临时agent) | 180s | 可能涉及多文件追踪 |

---

## 🚫 超时处理原则

1. **不要无限等待** — 每个任务必须有 timeout
2. **超时后记录日志** — 写入 health-log.md
3. **不要自动重试** — 只有幂等任务才重试
4. **区分"没跑完"和"失败了"** — 超时是"没跑完"

---

## ⚡ 实战经验

### ❌ 错误示范
- 设置 300s，但 Agent 在 120s 时反复重试站点，最终还是超时
- 原因：Agent 有"想做完整"的倾向

### ✅ 正确示范
- 并行 URL 抓取（3-4个）→ 90-120s
- 批量搜索 + 生成报告 → 180-240s
- 读文件 + 写文件 → 60-90s
- 复杂多步任务 → 180-300s

### 核心原则
> "拿到什么用什么，拿不到标注暂无数据"
> 不要让 Agent 陷入无限重试

---

## 🔧 OpenClaw subagent timeout 配置

在 `sessions_spawn` 时通过 `timeoutSeconds` 参数设置：

```javascript
sessions_spawn(
  task="论文分析任务...",
  runtime="subagent",
  agentId="paper-analyzer",
  timeoutSeconds=180,  // 论文分析：180s
  mode="run"
)
```

在 `openclaw.json` 中配置默认超时：

```json
{
  "agents": {
    "defaults": {
      "subagents": {
        "maxConcurrent": 4,
        "defaultTimeout": 120
      }
    }
  }
}
```

---

*最后更新: 2026-03-27*
