#!/bin/bash
# health-check.sh — 定时自检脚本（由 HEARTBEAT.md 驱动）
# 位置: ~/.openclaw/workspace/agent-system/scripts/health-check.sh

DATE=$(date +%Y-%m-%d)
TIME=$(date +"%H:%M")
ROOT="$HOME/.openclaw/workspace/agent-system"
LOG_DIR="$ROOT/health-logs"
LOG_FILE="$LOG_DIR/$DATE.md"

# 确保日志目录存在
mkdir -p "$LOG_DIR"

# 初始化当日日志（如果不存在）
if [ ! -f "$LOG_FILE" ]; then
    echo "# Health Log — $DATE" > "$LOG_FILE"
    echo "" >> "$LOG_FILE"
fi

echo "## $TIME 检查报告" >> "$LOG_FILE"

# ========== 检查一: GitHub Trending 报告 ==========
check_trending() {
    TRENDING_DIR="$HOME/audio-projects/github-trending"
    PROCESSED_LIST="$TRENDING_DIR/processed-list.txt"
    
    if [ ! -d "$TRENDING_DIR" ]; then
        echo "- 检查一: ⚠️ 警告 | trending目录不存在 ($TRENDING_DIR)" >> "$LOG_FILE"
        return
    fi
    
    # 找最新未处理的报告
    latest=$(find "$TRENDING_DIR" -name "report-*.md" -type f 2>/dev/null | sort -r | head -1)
    
    if [ -z "$latest" ]; then
        echo "- 检查一: OK | 无新报告" >> "$LOG_FILE"
        return
    fi
    
    filename=$(basename "$latest" .md)
    date_part=${filename#report-}
    
    # 检查是否已处理
    if [ -f "$PROCESSED_LIST" ] && grep -q "$date_part" "$PROCESSED_LIST"; then
        echo "- 检查一: OK | 报告 $date_part 已处理" >> "$LOG_FILE"
    else
        echo "- 检查一: 🟡 待处理 | 发现新报告 $date_part" >> "$LOG_FILE"
    fi
}

# ========== 检查二: 波束形成进度 ==========
check_beamforming() {
    SCRIPT="$HOME/audio-projects/beamforming-tasks/scripts/progress-monitor.py"
    
    if [ ! -f "$SCRIPT" ]; then
        echo "- 检查二: ⚠️ 警告 | progress-monitor.py 不存在" >> "$LOG_FILE"
        return
    fi
    
    # 运行监控脚本（10秒超时）
    result=$(timeout 10 python3 "$SCRIPT" 2>&1)
    exit_code=$?
    
    if [ $exit_code -eq 139 ]; then
        echo "- 检查二: 🔴 紧急 | 脚本崩溃 (SIGSEGV)" >> "$LOG_FILE"
    elif [ $exit_code -eq 124 ]; then
        echo "- 检查二: ⚠️ 警告 | 脚本执行超时" >> "$LOG_FILE"
    elif echo "$result" | grep -q "ERROR"; then
        echo "- 检查二: 🔴 紧急 | $result" >> "$LOG_FILE"
    elif echo "$result" | grep -q "WARNING"; then
        echo "- 检查二: 🟡 警告 | $result" >> "$LOG_FILE"
    else
        echo "- 检查二: OK | 进度正常" >> "$LOG_FILE"
    fi
}

# ========== 检查三: Agent 心跳状态 ==========
check_agent_heartbeat() {
    SHARED="$ROOT/shared/SHARED.md"
    
    if [ ! -f "$SHARED" ]; then
        echo "- 检查三: ⚠️ 警告 | SHARED.md 不存在" >> "$LOG_FILE"
        return
    fi
    
    # 简单检查：确认文件最近有更新（5分钟内）
    last_mod=$(stat -c %Y "$SHARED" 2>/dev/null)
    now=$(date +%s)
    diff=$((now - last_mod))
    
    if [ $diff -gt 300 ]; then
        echo "- 检查三: 🟡 警告 | SHARED.md 超过 $((diff/60)) 分钟未更新" >> "$LOG_FILE"
    else
        echo "- 检查三: OK | SHARED.md 正常 (${diff}s前更新)" >> "$LOG_FILE"
    fi
}

# ========== 检查四: 磁盘空间 ==========
check_disk_space() {
    shared_size=$(du -sh "$ROOT/shared" 2>/dev/null | cut -f1)
    
    if [ -z "$shared_size" ]; then
        echo "- 检查四: ⚠️ 警告 | 无法获取目录大小" >> "$LOG_FILE"
    else
        echo "- 检查四: OK | 共享目录: $shared_size" >> "$LOG_FILE"
    fi
}

# ========== 执行所有检查 ==========
echo "" >> "$LOG_FILE"
check_trending
check_beamforming
check_agent_heartbeat
check_disk_space
echo "" >> "$LOG_FILE"

echo "[$TIME] 健康检查完成" >> "$LOG_FILE"

# 输出到 stdout（方便调试）
cat "$LOG_FILE" | tail -10
