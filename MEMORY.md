# MEMORY.md — 长期记忆

## 🧠 L5 Obsidian Vault（2026-03-24 新增）
参考 Wesley AI 日记的 6 层记忆架构，建立了 Obsidian Vault 集成：

- **Vault 路径**: `/mnt/f/Obsidian Vault/`
- **L5 目录**: `99-Attachment/`
  - `strategy/` — 战略方向、重大决策（人类写入）
  - `decisions/` — 决策记录（ADR 格式）
  - `insights/` — 洞察、每日日志
  - `agents/` — 各 Agent 状态与知识
  - `shared-knowledge/` — 全团队共享规范
- **同步脚本**: `~/audio-projects/scripts/obsidian-sync.sh`
- **定时同步**: 每天 22:00 自动执行
- **标签系统**: `#verified` `#rejected` `#strategy` `#insight` `#decision`

## 关于用户
- 名字: Evan
- 时区: Asia/Shanghai
- 使用 OpenClaw 做音频研发
- 目标：OpenClaw + OpenCode 联合做开发

## VSCode Project Manager 项目列表 (2026-03-24)
VSCode Project Manager 配置文件：`C:\Users\evan\AppData\Roaming\Code\User\globalStorage\alefragnani.project-manager\projects.json`
（WSL同步副本：`~/audio-projects/vscode-pm-projects.json`）

共 **71 个项目**，按方向分类：

### 🎤 麦克风阵列 & DSP
- 麦克风阵列 (`e:\BaiduNetdiskDownload\音频信号处理\麦克风阵列`) [DSP, P5_多人交互, Array]
- 空间音频 (`e:\BaiduNetdiskDownload\音频信号处理\Audio practice\空间音频`) [DSP]
- ANC (`e:\BaiduNetdiskDownload\音频信号处理\Audio practice\ANC`) [Enhancement, DSP]
- 声场控制 (`g:\音频信号处理\声场控制`) [DSP]
- 回声消除 (`e:\BaiduNetdiskDownload\音频信号处理\回声消除`) [Enhancement, DSP]
- 音频测试 (`e:\BaiduNetdiskDownload\音频信号处理\音频测试`) [DSP, P8_技术标准]
- 机器人MIC阵列 (`e:\BaiduNetdiskDownload\音频信号处理\麦克风阵列\机器人MIC阵列`)
- 鲁东大学 (`e:\BaiduNetdiskDownload\音频信号处理\基础课程\鲁东大学`) [DSP]
- Spatial_Audio_Framework (`e:\BaiduNetdiskDownload\音频信号处理\Audio practice\空间音频\Spatial_Audio_Framework`) [DSP]
- microphoneArray-master (`e:\BaiduNetdiskDownload\音频信号处理\麦克风阵列\microphoneArray-master`)
- ConstantBeamwidthUCCA-main (`e:\论文研究与代码复现-1\麦克风阵列-1\ConstantBeamwidthUCCA-main\ConstantBeamwidthUCCA-main`)
- 麦克风阵列-1 (`e:\论文研究与代码复现-1\麦克风阵列-1`)
- 差分波束形成 UCA ICASSP2020 (`e:\论文研究与代码复现-1\麦克风阵列-1\2020 Differential Beamforming for Uniform Circular Array...`)
- export_fig (`e:\BaiduNetdiskDownload\音频信号处理\麦克风阵列\FYP-master\Code\Resources\export_fig`) [DSP, P5_多人交互, Array]
- 基于双传声器蓝牙耳机的降噪算法研究-1 (`e:\论文研究与代码复现-1\麦克风阵列-1\基于双传声器蓝牙耳机的降噪算法研究-1`) [Enhancement, P5_多人交互, Array]
- audioproject-main (`e:\论文研究与代码复现-1\麦克风阵列-1\Towards Bone-Conducted Vibration Speech Enhancement...`) [P1_准确性, P5_多人交互, P2_实时性, Enhancement, Array, ASR]

### 🗣️ 语音唤醒 (KWS/WakeWord)
- KWS-DS-CNN-for-embedded-master (`e:\KWS-DS-CNN-for-embedded-master\KWS-DS-CNN-for-embedded-master`) [WakeWord, P2_实时性]
- ML-KWS-for-MCU-master (`e:\ML-KWS-for-MCU-master\ML-KWS-for-MCU-master`) [WakeWord, MCU, P2_实时性]
- 关键词唤醒-1 (`e:\论文研究与代码复现-1\音频LLM-1\关键词唤醒-1`) [WakeWord, P2_实时性]
- wekws-main (`e:\论文研究与代码复现-1\音频LLM-1\关键词唤醒-1\2022 - WeKws...\wekws-main\wekws-main`) [WakeWord, P2_实时性]
- wekws-tcsn-main (`e:\wekws-tcsn-main\wekws-tcsn-main`) [WakeWord, P2_实时性]
- openWakeWord-main (`e:\openWakeWord-main\openWakeWord-main`) [WakeWord, P2_实时性]
- THE-2020-PERSONALIZED-VOICE-TRIGGER-CHALLENGE-BASELINE-SYSTEM-master [WakeWord, P3_拟人化, P2_实时性]

### 📝 语音识别 (ASR)
- wenet-main (`e:\AI语音-1\wenet-main`) [P1_准确性, ASR, P2_实时性]
- sherpa-onnx-master (`e:\sherpa-onnx-master\sherpa-onnx-master`) [P1_准确性, ASR, P2_实时性]
- speechbrain-develop (`e:\AI语音-1\speechbrain-develop\speechbrain-develop`) [P1_准确性, ASR, P2_实时性]
- espnet-master (`e:\espnet-master`) [P1_准确性, ASR, MCU, P2_实时性]
- whisper (`e:\github\whisper`) [P1_准确性, ASR, P2_实时性]
- SpeechAlgorithms-master (`e:\下载内容\Compressed\SpeechAlgorithms-master`) [P1_准确性, ASR, P2_实时性]

### 🔊 语音/音频增强 (Enhancement/AEC)
- MicWindNoiseGenerator (`e:\github\MicWindNoiseGenerator`) [Enhancement, Array]
- Dual-Microphone-Noise-Reduction-by-PLD-Technique-master (`e:\Dual-Microphone-Noise-Reduction-by-PLD-Technique-master`) [Enhancement, Array]
- virtualbass-master (`e:\论文研究与代码复现-1\外放音效-1\2021-Virtual Bass System...\virtualbass-master`) [Enhancement]
- Howling-Detection-NINOS2T-main (`e:\ANC反馈啸叫-1\Howling-Detection-NINOS2T-main`) [Enhancement]
- transformers-main (`e:\transformers-main\transformers-main`) [Enhancement]
- AEC-wRLS+FSMN (`e:\speech-processing-master2\speech-processing-master\AEC-wRLS+FSMN`) [P1_准确性, ASR, Enhancement, P2_实时性]
- android-dynamic-binaural-synthesis-master (`e:\BaiduNetdiskDownload\音频信号处理\android-dynamic-binaural-synthesis-master`) [P3_拟人化, TTS, Array, DSP]

### 🌐 GitHub 开源项目
- voice-engine (AEC) (`e:\GitHub\ec`) [Enhancement, AEC, Array]
- ODAS 声源定位 (`e:\GitHub\odas`) [Array, SSL, DSP]
- NoiseTorch 降噪 (`e:\GitHub\NoiseTorch`) [Enhancement, NS]
- SEPIA Framework (`e:\GitHub\sepia-web-audio`) [Enhancement, AEC, Array, Web]
- Integrated_AEC_NR KU Leuven (`e:\GitHub\Integrated_AEC_NR`) [AEC, NR, KULeuven]
- DoubleTalk_AEC KU Leuven (`e:\GitHub\DoubleTalk_AEC`) [AEC, KULeuven, MATLAB]
- EC_Evaluation_Toolbox (`e:\GitHub\EC-Evaluation-Toolbox`) [AEC, Evaluation, Toolbox]

### 🔧 MCU/嵌入式
- SD²固件V1.3.4 (`f:\开源小电视\小电视参考源码\SD²固件V1.3.4...`) [MCU, P2_实时性, P4_通信可靠性]
- fw-AC792_SDK-wifi_video_master (`f:\DTS音箱\fw-AC792_SDK-wifi_video_master`) [P4_通信可靠性]
- esp32c3 (`f:\esp32c3`) [MCU, P2_实时性]
- 立创实战派ESP32-S3-例程 (`h:\steam\package\立创·实战派ESP32-S3开发板资料\01-例程\立创实战派ESP32-S3-例程`) [MCU, P2_实时性]
- WIFI_PLUG_ESP12S_HF3F (`e:\磁保持WIFI智能插座\WIFI_PLUG_ESP12S_HF3F`) [MCU, P2_实时性, P4_通信可靠性]
- esp-adf-release-v2.x (`e:\esp-adf-release-v2.x\esp-adf-release-v2.x`) [MCU, P2_实时性]
- GoGoPi 智能视觉小车 (`g:\开源项目\187.GoGoPi智能视觉小车\5.附录\2.源码\GoGoPi`) [P6_多模态交互]

### 💻 AI Agent / 开发工具
- .openclaw (`c:\Users\jiang\.openclaw`)
- opencode (`vscode-remote://wsl+Ubuntu/home/evan/.config/opencode`)
- opencode-obsidian-main (`vscode-remote://wsl+Ubuntu/mnt/e/opencode-obsidian-main`)
- opencode-dev (`vscode-remote://wsl+Ubuntu/mnt/e/BaiduNetdiskDownload/jyw/opencode-dev/opencode-dev`)
- speechbrain WSL (`vscode-remote://wsl+Ubuntu/mnt/e/BaiduNetdiskDownload/jyw/speechbrain-develop/speechbrain-develop/speechbrain`)
- speechbrain-develop WSL (`vscode-remote://wsl+Ubuntu/mnt/e/BaiduNetdiskDownload/jyw/speechbrain-develop/speechbrain-develop`)
- hello-agents-main (`e:\BaiduNetdiskDownload\jyw\hello-agents-main`)
- .oh-my-opencode (`c:\Users\evan\.oh-my-opencode`)

### 📚 其他
- ThinkDSP-master (`e:\ThinkDSP-master`) [DSP]
- flm-audio-main (`e:\flm-audio-main\flm-audio-main`) [P1_准确性, DSP]
- audioreach-engine-master (`e:\audioreach-engine-master\audioreach-engine-master`) [P1_准确性, DSP]
- paper2word-1 (`e:\论文研究与代码复现-1\paper2word-1`)
- audio-lab-template (`e:\论文研究与代码复现-1\audio-lab-template`)
- 气动噪声 (`g:\音频信号处理\声场控制`) [DSP]

## 项目管理自动化架构 (2026-03-24 新增)

### 核心目标
统一管理分散的音频项目 → 每日自动分析 → 生成飞书文档

### 数据流
```
Windows VSCode PM (projects.json)
    ↓ 每日同步 (sync-vscode-pm.sh)
WSL ~/audio-projects/vscode-pm-projects.json
    ↓ 读取项目列表
每日分析脚本 (analyze-vscode-projects.py)
    ↓ Windows路径转换为WSL路径
逐个分析项目 (README/代码结构/技术栈/依赖)
    ↓ 生成Markdown报告
飞书文档 (feishu_create_doc)
    ↓ 推送到飞书群
```

### 目录结构
```
~/audio-projects/
  vscode-pm-projects.json       # VSCode PM配置同步副本
  /github/                      # GitHub发现的项目
    /beamforming/
    /speech-enhancement/
    /echo-cancellation/
    /microphone-array/
    /doa/
    /speech-separation/
    /kws/
    /asr/
  /local/                       # 本地分散的音频项目（从VSCode PM同步）
    /e/BaiduNetdiskDownload/音频信号处理/麦克风阵列/
    /e/GitHub/...
    /g/音频信号处理/...
    /f/...
  /zotero-papers/
  /analysis-reports/            # 项目分析报告 (Markdown)
    /daily/                     # 每日分析报告
    /projects/                  # 单项目详细报告
  /sync-logs/
  /scripts/
    sync-vscode-pm.sh           # 同步VSCode PM配置
    analyze-vscode-projects.py  # 分析VSCode PM所有项目
    daily-automation.sh         # 每日自动化主脚本
    github-discover.sh
    zotero-reader.py
    vscode-workspace.py
  audio-projects.code-workspace
```

### 待开发脚本
1. **sync-vscode-pm.sh** - 同步Windows VSCode PM配置到WSL
   - 源: `C:\Users\evan\AppData\Roaming\Code\User\globalStorage\alefragnani.project-manager\projects.json`
   - 目标: `~/audio-projects/vscode-pm-projects.json`
   - 路径转换: Windows路径 → WSL路径 (`e:\` → `/mnt/e/`, `g:\` → `/mnt/g/`)
2. **analyze-vscode-projects.py** - 分析VSCode PM中的所有项目
   - 读取 `vscode-pm-projects.json`
   - 转换Windows路径为WSL路径
   - 分析每个项目：README、代码结构、技术栈
   - 生成飞书文档

### 定时任务 (OpenClaw Cron)
- 每天 10:00 AM (Asia/Shanghai) 自动执行
- 执行内容：
  1. 同步 VSCode PM projects.json
  2. 分析所有项目
  3. 生成飞书文档（每个项目一篇）
  4. 推送到飞书群

### 飞书文档结构（每项目一篇）
1. 项目基本信息（名称、路径、标签）
2. README 解读
3. 技术栈分析
4. 代码结构
5. 相关标签分类（P1-P8质量维度）

## 6个音频模块代码项目 (2026-03-28 新增)

根据飞书表格，6个agent生成的代码项目位置：

| 模块 | 代码路径 | 飞书分析文档 |
|------|----------|-------------|
| SSL 声源定位 | `~/audio-projects/sound-source-localization-workspace/src/ssl/` | [SSL报告](https://my.feishu.cn/docx/INegdCNfJo2wesxKtpVcMyNjnKT) |
| AEC 回声消除 | `~/audio-projects/echo-cancellation-workspace/aec/` | [AEC报告](https://my.feishu.cn/docx/OK5odXSYnoz3AixzqNDcsIxLnTg) |
| VAD 语音活动检测 | `~/audio-projects/vad-workspace/vad/` | [VAD报告](https://my.feishu.cn/docx/GOOMdX1o7og417xvivjcrN0Hnse) |
| KWS 关键词唤醒 | `~/audio-projects/kws-workspace/kws/` | [KWS报告](https://my.feishu.cn/docx/CchcdhUr0oCHDgxzdahcJI3EnDe) |
| Speech Enhancement 语音增强 | `~/audio-projects/speech-enhancement-workspace/enhancement/` | [SE报告](https://my.feishu.cn/docx/N9jhdQWlVo7QhKxvxzRcTR9BnNh) |
| Beamforming 波束形成 | `~/audio-projects/beamformer/` | [Beamformer报告](https://my.feishu.cn/docx/OWPvd0SDdoxnvoxCw8ncmb5enAc) |

**每日定时任务 (新增):**
- 每天分析这6个模块的代码产出
- 协调 paper-analyzer agent 分析相关论文
- 生成飞书文档，包含理论解释 + 相关论文链接

## 项目 (Agent 列表)

共 **16 个 Agent**，分布在 `~/.openclaw/agents/` 和 `~/.openclaw/workspace/agent-system/agents/`

### 音频领域专家 Agent
- **bf-expert**: 波束形成专家
- **aec-expert**: 回声消除专家
- **vad-expert**: VAD 专家
- **se-expert**: 语音增强专家
- **kws-expert**: 关键词唤醒专家
- **ssl-expert**: 声源定位专家

### 流程/Pipeline Agent
- **audio-fusion**: 音频融合 Pipeline 协调
- **health-checker**: 健康检查 Agent

### 通用 Agent
- **paper-downloader**: 论文下载助手
- **paper-analyzer**: 论文分析助手 (音频相关)
- **daily-reporter**: 每日简报
- **audio-project-researcher**: 音频开源项目调研
- **tech-advisor**: 技术咨询
- **todo-manager**: 待办事项管理

### 系统级 Agent
- **main**: 主 Agent（协调者）
- **opencode**: 代码执行 Agent

## 音频开源项目管理 (2026-03-24)
完整的音频研发自动化工作流系统：

### 目录结构
```
~/audio-projects/
  /github/                    # GitHub发现的音频项目
  /local/                     # 本地分散项目（VSCode PM同步）
  /zotero-papers/             # Zotero论文JSON索引
  /analysis-reports/          # 项目分析报告
  /sync-logs/                 # 同步日志
  /scripts/                   # 自动化脚本
  audio-projects.code-workspace  # VS Code工作区文件
```

### 核心脚本
- **github-discover.sh**: 通过GitHub API搜索音频相关项目并clone
  - 用法: `bash github-discover.sh <topic> <max_results>`
  - Topics: beamforming, speech-enhancement, echo-cancellation, microphone-array, asr, kws, doa, speech-separation
- **zotero-reader.py**: 读取Zotero数据库（SQLite）
  - Zotero DB: `/mnt/e/Zotero/zotero.sqlite` (17K+条记录)
  - 用法: `python3 zotero-reader.py --limit 10 --json`
  - 自动过滤音频相关论文
- **analyze-projects.py**: 分析GitHub项目（README、技术栈、代码结构）
- **vscode-workspace.py**: 生成VS Code多目录工作区
- **sync-vscode-pm.sh**: 同步Windows VSCode PM配置 (TODO)
- **analyze-vscode-projects.py**: 分析VSCode PM所有项目 (TODO)

### 定时任务 (OpenClaw Cron)
- 每天 10:00 AM (Asia/Shanghai) 自动执行
- 执行内容：同步VSCode PM → GitHub发现 → 项目分析 → Zotero读取 → 报告生成 → 飞书推送
- 目标群: oc_7ef54660d02cd4bcdfae2e605695dde6

### Zotero 数据库
- 路径: `/mnt/e/Zotero/zotero.sqlite` (Windows E盘)
- 记录数: 17,354条 (3,483期刊论文 + 715会议论文 + 380预印本)
- 存储: `/mnt/e/Zotero/storage/` (PDF文件按item key存储)
- 主题覆盖: 麦克风阵列、波束形成、回声消除、语音增强等音频相关领域

## 论文分析工作流 (2026-03-08)
已建立完整的论文分析流程：
1. 用户发送论文PDF路径
2. OpenClaw调用OpenCode分析
3. 生成Markdown报告（按skill模板结构）
4. pandoc转换为Word
5. 保存到百度网盘同步文件夹

**Skill位置**: /home/evan/.openclaw/skills/paper-analyzer/SKILL.md

**报告保存路径**: E:\论文研究与代码复现-1\paper2word-1\

## 分析报告结构
1. 论文基本信息
2. 摘要解读（简洁中文总结）
3. 研究背景与动机
4. 信号模型详解（所有公式+符号解释）
5. 核心方法
6. 图片详细分析
7. 实验结果分析
8. 先前研究分析（方法+不足）
9. 核心创新点
10. 结论

## 偏好与设置
- 飞书作为主要聊天渠道
- 使用 MiniMax M2.5 模型
- 安装了 google-search, memory-setup, skill-vetter 等技能
- **论文下载偏好**: 只下载与音频/语音相关的论文（如 KWS、语音分离、麦克风阵列、ASR 等），避免下载无关领域
- **VSCode 项目管理**: 统一通过VSCode Project Manager管理，通过每日自动化分析并生成飞书文档

## 多Agent调度系统 (2026-03-25 新增, 2026-03-27 优化)
基于 OpenClaw subagent 的多Agent协作系统：

### 2026-03-27 架构改进
落地字节内部 OpenClaw 课程的最佳实践：

**新增文件**:
- `~/.openclaw/workspace/agent-system/shared/SHARED.md` — 跨Agent同步中枢
- `~/.openclaw/workspace/agent-system/agents/*/MEMORY.md` — 各Agent独立记忆
- `~/.openclaw/workspace/agent-system/scripts/health-check.sh` — 健康检查脚本
- `~/.openclaw/workspace/agent-system/docs/TASK-TIMEOUT.md` — 超时配置参考
- `~/.openclaw/workspace/agent-system/health-logs/` — 运行日志目录

**SHARED.md 同步机制**:
- 主Agent维护系统状态 + 各Agent回写专属区块
- 所有Agent启动时读取，完成任务后写回
- 异常记录 + 任务池（待处理/进行中/已完成）

**HEARTBEAT.md 健康检查四维度**:
1. GitHub Trending 报告（飞书文档同步）
2. 波束形成模块进度（工作时段09:00-17:00）
3. Agent 心跳状态（SHARED.md更新检测）
4. 磁盘空间/文件更新检查

**Agent 独立 Workspace**（隔离记忆）:
- paper-analyzer / daily-reporter / paper-downloader
- tech-advisor / audio-project-researcher
- 每个Agent有独立 MEMORY.md、统计、配置

**任务超时配置**:
- 论文分析: 180s | 论文下载: 90s
- 每日简报: 120s | 技术咨询: 180s
- 项目调研: 240s

- **系统目录**: `~/audio-projects/agent-system/`
- **调度脚本**: `task-queue.sh` - 任务队列管理
- **执行器**: `execute-tasks.sh` - HEARTBEAT调用
- **文档**: `README.md` - 完整使用指南

### 可用 Subagents
| Agent | 用途 |
|-------|------|
| paper-analyzer | 论文分析 |
| audio-project-researcher | 项目分析 |
| daily-reporter | 每日简报 |
| paper-downloader | 论文下载 |
| tech-advisor | 技术咨询 |

### 飞书多维表格
- **文档中心**: https://my.feishu.cn/base/LM2ibCLujaFU6Is22ckcgcbqnh9
- **app_token**: `LM2ibCLujaFU6Is22ckcgcbqnh9`
- **table_id**: `tblsrKguvbLuxcWb`

## 论文分析工作流优化 (2026-03-09)
参考 paper-distill-mcp 项目，持续优化 paper-analyzer：

### ✅ 已完成
1. **多平台推送** — 报告生成后自动推送到飞书群（标题+摘要+创新点+文件路径）
2. **论文搜索增强** — 安装 paper-distill-mcp，配置 mcporter，支持 9 源学术搜索
3. **VSCode PM统一管理** — 71个项目统一通过VSCode Project Manager管理

### 📋 待做
1. **sync-vscode-pm.sh** — 同步Windows VSCode PM配置到WSL
2. **analyze-vscode-projects.py** — 分析VSCode PM所有项目并生成飞书文档
3. Zotero 集成 — 一键收藏论文
4. **每日定时自动化** — 定时执行上述脚本并推送飞书

### 2026-03-16 新增
5. **多维表格联动** — 分析完成后自动写入"论文管理"表格
   - app_token: Vew5b2VxOaKC9MsHWFxcxe4FnIg
   - table_id: tblX3xGpu54SA2a0
   - 字段：论文标题、Arxiv ID、作者、阅读日期、研究领域、标签、摘要

### 2026-03-24 新增
6. **VSCode PM项目统一管理** — 71个音频项目通过VSCode Project Manager管理
7. **每日项目分析自动化** — 同步→分析→飞书文档全流程自动化
