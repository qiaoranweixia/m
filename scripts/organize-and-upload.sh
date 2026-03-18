#!/bin/bash
# 📦 整理文件并首次上传脚本

set -e
WORKSPACE="$HOME/openclaw-workspace"
cd "$WORKSPACE"

echo "=== 开始整理文件并上传 $(date '+%Y-%m-%d %H:%M:%S') ==="

# 创建目录结构
mkdir -p docs/dev-flow records/$(date '+%Y-%m') memory/$(date '+%Y-%m') cpp-learning logs

# 复制文档
[ -f "DEV-FLOW.md" ] && cp -n DEV-FLOW.md docs/dev-flow/ 2>/dev/null || true
[ -f "PROJECT-DASHBOARD.md" ] && cp -n PROJECT-DASHBOARD.md docs/dev-flow/ 2>/dev/null || true

# 复制 cpp 文件
if [ -d "$HOME/cpp" ]; then
    echo "💻 复制 C++ 学习文件..."
    cp -rn "$HOME/cpp/" cpp-learning/ 2>/dev/null || true
fi

# 添加所有文件
echo "📝 添加文件到 Git..."
git add docs/ records/ memory/ cpp-learning/ scripts/ *.md 2>/dev/null || true

# 检查并提交
if ! git diff --cached --quiet; then
    echo "💾 提交变更..."
    git commit -m "feat: 初始化项目结构和文档"
    
    echo "🚀 推送到 GitHub..."
    if git push -u origin main; then
        echo "✅ 上传成功！"
    else
        echo "❌ 推送失败"
        exit 1
    fi
else
    echo "⚠️ 无新内容"
fi

echo "=== 完成 ==="
