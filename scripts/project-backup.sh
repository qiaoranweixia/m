#!/bin/bash
# 💾 项目自动备份脚本
# 定期备份重要配置文件

BACKUP_DIR="/home/kali/backups"
TIMESTAMP=$(date +%Y%m%d_%H%M%S)
BACKUP_PATH="$BACKUP_DIR/backup_$TIMESTAMP"

mkdir -p "$BACKUP_PATH"

echo "📦 开始备份项目... $TIMESTAMP"

# 备份 OpenClaw 配置
if [ -d "/home/kali/.openclaw" ]; then
    cp -r /home/kali/.openclaw "$BACKUP_PATH/" 2>/dev/null
    echo "  ✅ OpenClaw 配置"
fi

# 备份工作区配置
if [ -d "/home/kali/openclaw-workspace" ]; then
    cp /home/kali/openclaw-workspace/*.md "$BACKUP_PATH/" 2>/dev/null
    echo "  ✅ 工作区文档"
fi

# 备份控制面板配置
if [ -d "/home/kali/projects/web/control-panel" ]; then
    cp /home/kali/projects/web/control-panel/PROJECT-RECORD.md "$BACKUP_PATH/" 2>/dev/null
    echo "  ✅ 控制面板记录"
fi

# 备份项目索引
if [ -f "/home/kali/PROJECTS-INDEX.md" ]; then
    cp /home/kali/PROJECTS-INDEX.md "$BACKUP_PATH/" 2>/dev/null
    echo "  ✅ 项目索引"
fi

# 创建备份清单
cat > "$BACKUP_PATH/BACKUP_INFO.md" << EOF
# 备份信息

- **时间**: $(date '+%Y-%m-%d %H:%M:%S')
- **主机**: $(hostname)
- **用户**: $(whoami)

## 备份内容

$(ls -la "$BACKUP_PATH")

## 系统状态

### 端口
\`\`\`
$(ss -tlnp | grep LISTEN | head -20)
\`\`\`

### 进程（Top 10）
\`\`\`
$(ps aux --sort=-%cpu | head -11)
\`\`\`

EOF

echo "  ✅ 备份信息"
echo ""
echo "💾 备份完成：$BACKUP_PATH"

# 清理 7 天前的备份
find "$BACKUP_DIR" -type d -name "backup_*" -mtime +7 -exec rm -rf {} + 2>/dev/null
echo "🧹 已清理 7 天前的备份"
