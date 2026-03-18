#!/bin/bash
# 📦 每日自动上传脚本
# 自动上传记录和记忆文档到 GitHub

set -e

WORKSPACE="$HOME/openclaw-workspace"
LOG_FILE="$WORKSPACE/logs/upload-$(date '+%Y-%m-%d').log"

mkdir -p "$WORKSPACE/logs"

echo "=== 开始每日上传 $(date '+%Y-%m-%d %H:%M:%S') ===" | tee -a "$LOG_FILE"

cd "$WORKSPACE"

# 检查 Git 仓库
if [ ! -d ".git" ]; then
    echo "❌ 错误：不是 Git 仓库" | tee -a "$LOG_FILE"
    exit 1
fi

# 检查远程仓库
if ! git remote -v | grep -q origin; then
    echo "❌ 错误：未配置远程仓库" | tee -a "$LOG_FILE"
    echo "请运行：git remote add origin git@github.com:你的用户名/仓库名.git" | tee -a "$LOG_FILE"
    exit 1
fi

# 添加新文件
echo "📝 添加新文件..." | tee -a "$LOG_FILE"
git add records/ memory/ 2>/dev/null || true

# 检查是否有变更
if git diff --cached --quiet; then
    echo "✅ 无新内容，跳过上传" | tee -a "$LOG_FILE"
    exit 0
fi

# 提交
echo "💾 提交变更..." | tee -a "$LOG_FILE"
git commit -m "daily: 自动上传 $(date '+%Y-%m-%d %H:%M')"

# 推送
echo "🚀 推送到 GitHub..." | tee -a "$LOG_FILE"
if git push origin main 2>&1 | tee -a "$LOG_FILE"; then
    echo "✅ 上传成功！" | tee -a "$LOG_FILE"
else
    echo "❌ 上传失败，请检查网络连接" | tee -a "$LOG_FILE"
    exit 1
fi

echo "=== 上传完成 ===" | tee -a "$LOG_FILE"
