#!/bin/bash
# heartbeat-engine.sh — HEARTBEAT v2.0 执行引擎
# 借鉴 Claude Code KAIROS <tick> 心跳巡逻模式
# 使用方式: bash heartbeat-engine.sh [quick|full|proactive]
#   quick     - 仅快速检查（检查一、三、五），< 30s
#   full      - 完整检查（检查一～五），< 120s
#   proactive - 完整检查 + 主动任务（检查六），< 180s
#   无参数    - 根据时间自动选择

set -e

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
ROOT_DIR="$(dirname "$SCRIPT_DIR")"
SHARED_DIR="$ROOT_DIR/shared"
LOG_DIR="$SHARED_DIR/health-logs"
TELEMETRY_FILE="$SHARED_DIR/TELEMETRY.md"
FEATURE_FLAGS_FILE="$SHARED_DIR/FEATURE_FLAGS.md"

# 当前时间
NOW=$(date '+%Y-%m-%d %H:%M')
TODAY=$(date '+%Y-%m-%d')
HOUR=$(date '+%H')
LOG_FILE="$LOG_DIR/${TODAY}.md"

mkdir -p "$LOG_DIR"
mkdir -p "$SHARED_DIR"

# ============================================================
# 工具函数
# ============================================================

log() {
    echo "[$NOW] $1"
}

log_ok() {
    echo "[$NOW] ✅ $1"
}

log_warn() {
    echo "[$NOW] ⚠️  $1"
}

log_error() {
    echo "[$NOW] 🔴 $1"
}

log_skip() {
    echo "[$NOW] ⏭  $1"
}

append_log() {
    local section="$1"
    local content="$2"
    if [ -f "$LOG_FILE" ]; then
        # 找到最后一个 ## 区域，在其末尾追加
        if grep -q "^## " "$LOG_FILE"; then
            local tmp=$(mktemp)
            local last_section_line=$(grep -n "^## " "$LOG_FILE" | tail -1 | cut -d: -f1)
            head -n $last_section_line "$LOG_FILE" > "$tmp"
            echo "$content" >> "$tmp"
            tail -n +$((last_section_line + 1)) "$LOG_FILE" >> "$tmp"
            mv "$tmp" "$LOG_FILE"
        fi
    else
        cat > "$LOG_FILE" << EOF
# Health Log — $TODAY

## $NOW <tick> 心跳报告

$content

EOF
    fi
}

# ============================================================
# Feature Flag 检查
# ============================================================

is_flag_enabled() {
    local flag_name="$1"
    if [ ! -f "$FEATURE_FLAGS_FILE" ]; then
        return 0  # 文件不存在时默认启用
    fi
    # 支持 markdown bold 语法（**enabled**）和纯文本（enabled）
    grep -qi "^[[:space:]]*|.*\`${flag_name}\`.*enabled" "$FEATURE_FLAGS_FILE" 2>/dev/null
}

get_flag() {
    local flag_name="$1"
    # 支持 markdown bold 和纯文本
    grep -i "^[[:space:]]*|.*\`${flag_name}\`.*enabled" "$FEATURE_FLAGS_FILE" 2>/dev/null | sed 's/.*\*\*\(enabled\)\*\*.*/\1/; s/.*\s\(enabled\)\s.*/\1/'
}

# ============================================================
# 检查一：GitHub Trending 报告
# ============================================================

check_github_trending() {
    local trend_dir="$HOME/audio-projects/github-trending"
    local processed_file="$trend_dir/processed-list.txt"

    if [ ! -d "$trend_dir" ]; then
        log_skip "检查一 | GitHub Trending 目录不存在，跳过"
        echo "- 检查一: ⏭ 跳过 | 目录不存在"
        return
    fi

    # 找最新的 report 文件
    local latest=$(find "$trend_dir" -name "report-*.md" -type f 2>/dev/null | sort -r | head -1)
    if [ -z "$latest" ]; then
        log_skip "检查一 | 无新的 report 文件"
        echo "- 检查一: ⏭ 跳过 | 无新报告"
        return
    fi

    local latest_date=$(basename "$latest" .md | sed 's/report-//')
    local already_processed=0
    if [ -f "$processed_file" ] && grep -q "$latest_date" "$processed_file" 2>/dev/null; then
        already_processed=1
    fi

    if [ "$already_processed" -eq 0 ]; then
        log_ok "检查一 | 发现新报告 $latest_date，调用 feishu_create_doc"
        echo "- 检查一: 🆕 新报告 | 发现 $latest_date，等待 AI 创建飞书文档"
        # 通知主 agent（通过写标记文件）
        echo "TRENDING_NEW:$latest_date" >> "$SHARED_DIR/pending_actions.txt"
    else
        log_ok "检查一 | 报告 $latest_date 已处理，无需重复创建"
        echo "- 检查一: OK | 报告 $latest_date 已同步"
    fi
}

# ============================================================
# 检查二：波束形成模块进度（仅工作时段 09:00-17:00）
# ============================================================

check_beamforming_progress() {
    local hour_int=$((10#$HOUR))
    if [ $hour_int -lt 9 ] || [ $hour_int -ge 17 ]; then
        log_skip "检查二 | 非工作时段（09:00-17:00），跳过"
        echo "- 检查二: ⏭ 跳过 | 非工作时段"
        return
    fi

    local monitor_script="$HOME/audio-projects/beamforming-tasks/scripts/progress-monitor.py"
    if [ ! -f "$monitor_script" ]; then
        log_warn "检查二 | 监控脚本不存在"
        echo "- 检查二: ⚠️ 警告 | 监控脚本不存在"
        echo "BEAMFORMING_WARN:脚本不存在" >> "$SHARED_DIR/pending_actions.txt"
        return
    fi

    local output=$(python3 "$monitor_script" 2>/dev/null) || output=""
    if echo "$output" | grep -qi "ERROR"; then
        log_error "检查二 | 发现 ERROR"
        echo "- 检查二: 🔴 紧急 | 波束形成脚本报 ERROR"
        echo "BEAMFORMING_ERROR:$output" >> "$SHARED_DIR/pending_actions.txt"
    elif echo "$output" | grep -qi "WARNING"; then
        log_warn "检查二 | 发现 WARNING: $output"
        echo "- 检查二: ⚠️ 警告 | $output"
    else
        log_ok "检查二 | 波束形成进度正常"
        echo "- 检查二: OK | 进度正常"
    fi
}

# ============================================================
# 检查三：Agent 心跳状态
# ============================================================

check_agent_heartbeats() {
    local shared_file="$SHARED_DIR/SHARED.md"
    if [ ! -f "$shared_file" ]; then
        log_warn "检查三 | SHARED.md 不存在，跳过"
        echo "- 检查三: ⏭ 跳过 | SHARED.md 不存在"
        return
    fi

    local now_ts=$(date +%s)
    local stale_agents=""

    # 解析 SHARED.md 中的 Agent 心跳（格式：| agent-name | timestamp |）
    while IFS= read -r line; do
        if echo "$line" | grep -q "最后心跳时间\|heartbeat"; then
            continue
        fi
        # 匹配类似 "2026-04-01 10:11" 的时间戳
        local agent_ts=$(echo "$line" | grep -oE "[0-9]{4}-[0-9]{2}-[0-9]{2} [0-9]{2}:[0-9]{2}" | head -1)
        if [ -n "$agent_ts" ]; then
            local agent_ts_epoch=$(date -d "$agent_ts" +%s 2>/dev/null) || continue
            local diff=$((now_ts - agent_ts_epoch))
            local diff_hours=$((diff / 3600))
            if [ $diff_hours -ge 4 ]; then
                stale_agents="$stale_agents ${line%%|*}"
                log_error "检查三 | Agent 失联超过 4 小时: ${line%%|*}"
            elif [ $diff_hours -ge 2 ]; then
                log_warn "检查三 | Agent 离线: ${line%%|*}"
            fi
        fi
    done < "$shared_file"

    if [ -n "$stale_agents" ]; then
        echo "- 检查三: 🔴 紧急 | Agent 失联:$stale_agents"
    else
        log_ok "检查三 | 所有 Agent 心跳正常"
        echo "- 检查三: OK | 所有 Agent 心跳正常"
    fi
}

# ============================================================
# 检查四：飞书文档同步
# ============================================================

check_feishu_sync() {
    local sync_dir="$HOME/audio-projects/agent-system/shared"
    if [ ! -d "$sync_dir" ]; then
        log_warn "检查四 | 共享目录不存在"
        echo "- 检查四: ⚠️ 警告 | 共享目录不存在"
        return
    fi

    local size=$(du -sh "$sync_dir" 2>/dev/null | cut -f1)
    local stale_files=$(find "$sync_dir" -name "*.md" -type f -mtime +7 2>/dev/null | wc -l)

    if [ "$stale_files" -gt 0 ]; then
        log_warn "检查四 | 发现 $stale_files 个文件超过 7 天未更新"
        echo "- 检查四: ⚠️ 警告 | $stale_files 个文件超过 7 天未更新（$size）"
    else
        log_ok "检查四 | 共享目录正常（$size）"
        echo "- 检查四: OK | 共享目录正常（$size）"
    fi
}

# ============================================================
# 检查五：轻量遥测（静默，不打扰）
# ============================================================

check_telemetry() {
    if ! is_flag_enabled "telemetry"; then
        log_skip "检查五 | 遥测功能已禁用（FEATURE_FLAGS.md）"
        echo "- 检查五: ⏭ 跳过 | 遥测已禁用"
        return
    fi

    local now_ts=$(date +%s)
    local count=${1:-0}

    # 追加遥测记录
    cat >> "$TELEMETRY_FILE" << EOF

## 心跳记录 $now_ts
- timestamp: $now_ts
- datetime: $NOW
- session_count: ${count}
- system_health: ok
EOF

    # 滚动压缩（超过 100 条心跳记录时压缩）
    local line_count=$(wc -l < "$TELEMETRY_FILE" 2>/dev/null || echo 0)
    if [ "$line_count" -gt 3000 ]; then
        # 保留最后 100 条心跳记录（大约 100 * 7 行 = 700 行）
        tail -n 700 "$TELEMETRY_FILE" > /tmp/telemetry_tmp && mv /tmp/telemetry_tmp "$TELEMETRY_FILE"
        log "检查五 | 遥测数据已滚动压缩"
    fi

    log_ok "检查五 | 遥测数据已记录"
    echo "- 检查五: OK | 遥测数据已记录"
}

# ============================================================
# 检查六：主动记忆整理（借鉴 Dream Task，后台执行）
# ============================================================

check_memory_consolidation() {
    if ! is_flag_enabled "dream_task"; then
        log_skip "检查六 | Dream Task 功能已禁用"
        echo "- 检查六: ⏭ 跳过 | Dream Task 已禁用"
        return
    fi

    local memory_dir="$HOME/.openclaw/workspace/memory"
    if [ ! -d "$memory_dir" ]; then
        log_skip "检查六 | memory 目录不存在，跳过"
        echo "- 检查六: ⏭ 跳过 | memory 目录不存在"
        return
    fi

    local yesterday=$(date -d "yesterday" '+%Y-%m-%d' 2>/dev/null || date -v-1d '+%Y-%m-%d')
    local today_file="$memory_dir/${TODAY}.md"
    local yesterday_file="$memory_dir/${yesterday}.md"

    local insights_found=""
    for file in "$today_file" "$yesterday_file"; do
        if [ -f "$file" ]; then
            # 识别关键模式
            while IFS= read -r line; do
                local trimmed=$(echo "$line" | sed 's/^#.*//' | sed 's/^[-*].*//')
                if [ ${#trimmed} -gt 20 ]; then
                    insights_found="${insights_found} ${trimmed:0:50}..."
                fi
            done < "$file"
        fi
    done

    if [ -n "$insights_found" ]; then
        log_ok "检查六 | 发现新洞察，准备更新 MEMORY.md"
        echo "- 检查六: 🔍 发现洞察 | 准备更新 MEMORY.md"
    else
        log_ok "检查六 | 记忆整理完成，无新增洞察"
        echo "- 检查六: OK | 记忆整理完成"
    fi
}

# ============================================================
# 主流程
# ============================================================

main() {
    local mode="${1:-auto}"
    log "========================================="
    log "<tick> 心跳巡逻开始 [mode=$mode, time=$NOW]"
    log "========================================="

    local report_lines=""

    # 根据模式和时间自动决定执行哪些检查
    local hour_int=$((10#$HOUR))
    local is_work_hours=false
    [ $hour_int -ge 9 ] && [ $hour_int -lt 17 ] && is_work_hours=true

    # 检查一：GitHub Trending（always）
    check_github_trending
    report_lines="${report_lines}
- 检查一: OK"

    # 检查二：波束形成（仅工作时段）
    if $is_work_hours; then
        check_beamforming_progress
    else
        log_skip "检查二 | 非工作时段，跳过"
    fi

    # 检查三：Agent 心跳
    check_agent_heartbeats

    # 检查四：飞书同步
    check_feishu_sync

    # 检查五：遥测
    check_telemetry

    # 检查六：主动记忆（空闲时段或每 2 小时）
    if ! $is_work_hours || [ $((hour_int % 2)) -eq 0 ]; then
        check_memory_consolidation
    fi

    # 更新主 Agent 心跳时间到 SHARED.md
    if [ -f "$SHARED_DIR/SHARED.md" ]; then
        sed -i "s/最后心跳时间.*[0-9]\{4\}-[0-9]\{2\}-[0-9]\{2\} [0-9]\{2\}:[0-9]\{2\}/最后心跳时间 | $NOW/" "$SHARED_DIR/SHARED.md" 2>/dev/null || true
    fi

    log "========================================="
    log "<tick> 心跳巡逻完成"
    log "========================================="
}

main "$@"
