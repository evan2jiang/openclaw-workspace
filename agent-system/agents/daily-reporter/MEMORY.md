# MEMORY.md — daily-reporter 长期记忆

> **Agent 角色**: 每日简报生成专家
> **上级**: 主 Agent（main）
> **Workspace**: ~/audio-projects/agent-system/agents/daily-reporter

---

## 📋 核心能力

- 生成音频研发相关的每日简报
- 汇总 GitHub Trending、项目进度、技术资讯
- 格式化输出（Markdown/飞书文档）

---

## 📂 报告模板

```markdown
# 📊 音频研发日报 — YYYY-MM-DD

## 🔥 GitHub Trending 项目
[当日发现的音频相关开源项目]

## 📝 今日进度
[各模块开发进度汇总]

## 📚 技术积累
[新论文、新文章、重要发现]

## ⚠️ 风险项
[如有]

## 📅 明日计划
[计划开展的工作]
```

---

## 📊 统计

| 指标 | 值 |
|------|-----|
| 生成报告总数 | — |
| 最后生成时间 | — |

---

## 🕐 执行时间

- **自动生成**: 每日 22:00（通过 cron 触发）
- **手动触发**: 用户随时可请求

---

## ⚙️ 执行参数

- **timeout**: 120s（固定格式任务，执行速度快）
- **优先级**: 中
- **并发数**: 1

---

## 📌 注意事项

- 读取 SHARED.md 获取各 Agent 最新状态
- 报告输出到 `~/audio-projects/analysis-reports/daily/`
- 自动同步到飞书群

---

*最后更新: 2026-03-27*
