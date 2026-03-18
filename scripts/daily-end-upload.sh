#!/bin/bash
# 🌙 每日结束自动上传脚本
# 在每天结束时自动上传所有记录

set -e

WORKSPACE="$HOME/openclaw-workspace"
LOG_FILE="$WORKSPACE/logs/daily-upload-$(date '+%Y-%m-%d').log"

mkdir -p "$WORKSPACE/logs"

echo "=== 每日结束上传 $(date '+%Y-%m-%d %H:%M:%S') ===" | tee -a "$LOG_FILE"

cd "$WORKSPACE"

# 检查 Git 仓库
if [ ! -d ".git" ]; then
    echo "❌ 不是 Git 仓库" | tee -a "$LOG_FILE"
    exit 1
fi

# 检查远程仓库
if ! git remote -v | grep -q origin; then
    echo "⚠️ 未配置远程仓库" | tee -a "$LOG_FILE"
    exit 0
fi

# 添加所有新文件
echo "📝 添加新文件..." | tee -a "$LOG_FILE"
git add records/ memory/ scripts/ 2>/dev/null || true

# 检查是否有变更
if git diff --cached --quiet; then
    echo "✅ 今日无新内容" | tee -a "$LOG_FILE"
else
    # 提交
    echo "💾 提交变更..." | tee -a "$LOG_FILE"
    git commit -m "daily: 每日结束自动上传 $(date '+%Y-%m-%d %H:%M')"
    
    # 推送
    echo "🚀 推送到 GitHub..." | tee -a "$LOG_FILE"
    if git push origin main 2>&1 | tee -a "$LOG_FILE"; then
        echo "✅ 今日上传成功！" | tee -a "$LOG_FILE"
    else
        echo "⚠️ 上传失败（可能是网络问题）" | tee -a "$LOG_FILE"
    fi
fi

# 生成每日总结
echo "" | tee -a "$LOG_FILE"
echo "📊 今日上传总结：" | tee -a "$LOG_FILE"
echo "- 记录文件：$(find records/$(date '+%Y-%m') -name "*.md" 2>/dev/null | wc -l) 个" | tee -a "$LOG_FILE"
echo "- 记忆文件：$(find memory/$(date '+%Y-%m') -name "*.md" 2>/dev/null | wc -l) 个" | tee -a "$LOG_FILE"
echo "=== 上传完成 ===" | tee -a "$LOG_FILE"
