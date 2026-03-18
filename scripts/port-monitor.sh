#!/bin/bash
# 🔌 端口变化监控脚本
# 检测端口开放/关闭并记录

LOG_DIR="/home/kali/openclaw-workspace/logs"
PORT_LOG="$LOG_DIR/port-changes.log"
LAST_PORTS="$LOG_DIR/last-ports.txt"
CURRENT_PORTS="$LOG_DIR/current-ports.txt"

mkdir -p "$LOG_DIR"

# 获取当前端口列表
ss -tlnp 2>/dev/null | grep LISTEN | awk '{print $5}' | sort > "$CURRENT_PORTS"

# 如果是第一次运行，创建基准
if [ ! -f "$LAST_PORTS" ]; then
    cp "$CURRENT_PORTS" "$LAST_PORTS"
    echo "📝 创建端口基准：$(date)" >> "$PORT_LOG"
    exit 0
fi

# 比较端口变化
NEW_PORTS=$(comm -13 "$LAST_PORTS" "$CURRENT_PORTS")
CLOSED_PORTS=$(comm -23 "$LAST_PORTS" "$CURRENT_PORTS")

# 记录新开放端口
if [ ! -z "$NEW_PORTS" ]; then
    echo "" >> "$PORT_LOG"
    echo "🔴 [$(date '+%Y-%m-%d %H:%M:%S')] 新开放端口:" >> "$PORT_LOG"
    echo "$NEW_PORTS" | while read port; do
        PROC=$(ss -tlnp | grep "$port" | grep -oP 'users:\(\("\K[^"]+')
        PID=$(ss -tlnp | grep "$port" | grep -oP 'pid=\K[0-9]+')
        echo "  + $port - 进程：$PROC (PID: $PID)" >> "$PORT_LOG"
    done
fi

# 记录关闭的端口
if [ ! -z "$CLOSED_PORTS" ]; then
    echo "" >> "$PORT_LOG"
    echo "🟢 [$(date '+%Y-%m-%d %H:%M:%S')] 关闭端口:" >> "$PORT_LOG"
    echo "$CLOSED_PORTS" | while read port; do
        echo "  - $port" >> "$PORT_LOG"
    done
fi

# 更新基准
cp "$CURRENT_PORTS" "$LAST_PORTS"

# 有变化时输出提示
if [ ! -z "$NEW_PORTS" ] || [ ! -z "$CLOSED_PORTS" ]; then
    echo "⚠️ 端口变化已记录到：$PORT_LOG"
    echo "新开放：$(echo "$NEW_PORTS" | wc -w) 个"
    echo "已关闭：$(echo "$CLOSED_PORTS" | wc -w) 个"
else
    echo "✅ 端口无变化"
fi
