#!/bin/bash
# 📝 OpenClaw 自动记录脚本
# 记录系统状态、端口变化、进程信息到日志

LOG_DIR="/home/kali/openclaw-workspace/logs"
RECORD_FILE="$LOG_DIR/system-record-$(date +%Y-%m-%d).md"

# 创建日志目录
mkdir -p "$LOG_DIR"

# 记录头部
cat >> "$RECORD_FILE" << EOF

## ⏰ 记录时间：$(date '+%Y-%m-%d %H:%M:%S')

---

### 📊 系统状态

#### 运行进程
\`\`\`
$(ps aux --sort=-%mem | head -15)
\`\`\`

#### 开放端口
\`\`\`
$(ss -tlnp 2>/dev/null | grep LISTEN)
\`\`\`

#### 资源使用
\`\`\`
$(free -h | grep Mem)
$(df -h / | tail -1)
\`\`\`

#### OpenClaw 状态
\`\`\`
$(openclaw status 2>&1 | head -20)
\`\`\`

#### 活跃会话
\`\`\`
$(openclaw sessions list 2>&1 | head -20)
\`\`\`

#### Cron 任务
\`\`\`
$(openclaw cron list 2>&1 | head -20)
\`\`\`

---

EOF

echo "✅ 系统记录已更新：$RECORD_FILE"

# 任务完成后自动上传到 GitHub
if [ -f "$HOME/openclaw-workspace/scripts/auto-upload-on-complete.sh" ]; then
    echo "📦 触发自动上传..."
    bash "$HOME/openclaw-workspace/scripts/auto-upload-on-complete.sh" &
fi
