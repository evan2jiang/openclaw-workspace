# MEMORY.md — audio-project-researcher 长期记忆

> **Agent 角色**: 音频开源项目调研专家
> **上级**: 主 Agent（main）
> **Workspace**: ~/audio-projects/agent-system/agents/audio-project-researcher

---

## 📋 核心能力

- GitHub 项目发现与分析
- 开源音频项目技术评估
- 竞品分析
- 项目报告生成

---

## 📂 分类目录

| 方向 | 本地路径 | 说明 |
|------|---------|------|
| beamforming | `~/audio-projects/github/beamforming/` | 波束形成相关 |
| speech-enhancement | `~/audio-projects/github/speech-enhancement/` | 语音增强相关 |
| echo-cancellation | `~/audio-projects/github/echo-cancellation/` | 回声消除相关 |
| microphone-array | `~/audio-projects/github/microphone-array/` | 麦克风阵列相关 |
| doa | `~/audio-projects/github/doa/` | 声源定位相关 |
| speech-separation | `~/audio-projects/github/speech-separation/` | 语音分离相关 |
| kws | `~/audio-projects/github/kws/` | 关键词唤醒相关 |
| asr | `~/audio-projects/github/asr/` | 语音识别相关 |

---

## 📊 统计

| 指标 | 值 |
|------|-----|
| 发现项目总数 | — |
| 最后调研时间 | — |
| 各方向项目数 | — |

---

## 🔍 调研模板

```markdown
# [项目名] 调研报告

## 基本信息
- GitHub URL:
- Stars:
- License:
- 主要语言:

## 项目简介
[一句话描述]

## 技术栈
[核心技术、框架、依赖]

## 代码结构
[目录结构分析]

## 优缺点
### 优点
1.
### 缺点
1.

## 适用场景
[什么情况下适合用]

## 竞品对比
[与其他类似项目对比]

## 结论
[是否值得跟进 / 如何跟进]
```

---

## ⚙️ 执行参数

- **timeout**: 240s（涉及 GitHub API + README 分析）
- **优先级**: 中
- **并发数**: 2（可并行调研多个项目）

---

## 📌 注意事项

- 调研完成后自动写入 SHARED.md 回写区
- 每个项目生成独立 Markdown 报告
- 报告输出到 `~/audio-projects/analysis-reports/projects/`
- Stars < 50 的项目可快速扫描不做深入分析

---

*最后更新: 2026-03-27*
