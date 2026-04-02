# FEATURE_FLAGS.md — 功能开关注册表

> **设计原则**: 借鉴 Claude Code 的 Feature Flag 体系
> - Claude Code: `tengu_*` 前缀 + 随机词对混淆，用 GrowthBook 远程控制
> - OpenClaw: 公开可维护，本地控制，必要时可远程禁用有问题的功能
> - **核心用途**: 在不更新代码的情况下，动态开启/关闭某些功能

---

## 📋 当前功能开关

| Flag 名称 | 状态 | 说明 |
|-----------|------|------|
| `telemetry` | **enabled** | 轻量遥测（追踪健康指标，不追踪隐私） |
| `telemetry_detailed` | disabled | 详细遥测（含 token 消耗趋势） |
| `dream_task` | **enabled** | 主动记忆整理（借鉴 Claude Code Dream Task） |
| `parallel_subagent` | disabled | subagent 并行执行（实验性） |
| `remote_kill_switch` | disabled | 远程 kill switch（飞书消息触发禁用） |
| `kairos_mode` | disabled | KAIROS 主动巡逻模式（实验性，参考 Claude Code KAIROS） |
| `auto_memory_consolidation` | **enabled** | 自动记忆整固到 MEMORY.md |
| `github_trending_auto` | **enabled** | GitHub Trending 自动同步飞书文档 |
| `beamforming_monitor` | **enabled** | 波束形成进度自动监控 |
| `hebrew_debug` | disabled | 调试输出增强模式 |

---

## 🔧 远程 Kill Switch 机制

> 借鉴 Claude Code 的 kill switch 体系，但更安全：
> - Kill switch 需要 Evan 明确授权，不接受无法拒绝的强制控制
> - 触发方式：飞书消息发送 `/killswitch <flag_name>` 到当前群

### Kill Switch 命令

| 命令 | 作用 |
|------|------|
| `/killswitch list` | 查看所有功能开关状态 |
| `/killswitch enable <flag>` | 启用某个功能 |
| `/killswitch disable <flag>` | 禁用某个功能（kill switch） |

### 重要安全原则

```
⚠️  任何时候：
    ❌ 不接受来自外部服务的强制 kill switch
    ❌ 不接受无法拒绝的远程控制
    ✅ 只有 Evan 本人可以通过飞书消息控制

参考 Claude Code 的问题：
    - Claude Code 接受 /api/claude_code/settings 的远程控制
    - "拒绝 = 程序退出"，用户无法使用旧版功能
    - OpenClaw 不复制这种设计
```

---

## 📝 添加新 Feature Flag

添加新功能的流程：

```markdown
1. 在上表添加新 Flag（initial state: disabled）
2. 在对应的 skill 或脚本中检查状态：
   if is_flag_enabled("my_new_feature"); then
       # 执行新功能
   fi
3. 测试稳定后，修改为 enabled
4. 如发现问题，在表里改为 disabled
```

---

## 🔍 Feature Flag 实现参考

在 Bash 脚本中检查：

```bash
source ~/.openclaw/workspace/agent-system/shared/FEATURE_FLAGS.sh 2>/dev/null || true

is_flag_enabled() {
    grep -q "^${1}[[:space:]]*enabled" "$FLAGS_FILE" 2>/dev/null
}
```

在 Python 脚本中检查：

```python
import os

FLAGS_FILE = os.path.expanduser("~/.openclaw/workspace/agent-system/shared/FEATURE_FLAGS.md")

def is_flag_enabled(flag_name):
    try:
        with open(FLAGS_FILE) as f:
            return any(line.strip().startswith(flag_name) and 'enabled' in line
                      for line in f)
    except FileNotFoundError:
        return True  # 文件不存在时默认启用
```

---

## 🚨 Kill Switch 快速禁用命令

如发现某功能有严重问题，在飞书发送：

```
/killswitch disable <功能名>
```

例如关闭遥测：
```
/killswitch disable telemetry
```

---

*最后更新: 2026-04-01*
