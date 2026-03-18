#!/bin/bash
# 📁 文件整理脚本
# 自动整理记录和记忆文档到分类目录

set -e

WORKSPACE="$HOME/openclaw-workspace"

echo "=== 开始整理文件 $(date '+%Y-%m-%d %H:%M:%S') ==="

cd "$WORKSPACE"

# 创建目录结构
echo "📁 创建目录结构..."
mkdir -p docs/dev-flow
mkdir -p records/$(date '+%Y-%m')
mkdir -p memory/$(date '+%Y-%m')
mkdir -p cpp-learning/projects
mkdir -p cpp-learning/exercises
mkdir -p cpp-learning/notes
mkdir -p logs

# 移动开发流程文档
echo "📝 整理开发流程文档..."
[ -f "DEV-FLOW.md" ] && mv -n DEV-FLOW.md docs/dev-flow/ 2>/dev/null || true
[ -f "PROJECT-DASHBOARD.md" ] && mv -n PROJECT-DASHBOARD.md docs/dev-flow/ 2>/dev/null || true

# 整理记录文件（按月份）
echo "📋 整理记录文件..."
for file in records/*.md; do
    if [ -f "$file" ] && [ "$(basename "$file")" != "README.md" ]; then
        # 从文件名提取日期
        filename=$(basename "$file")
        # 移动到对应月份目录
        mv -n "$file" records/$(date '+%Y-%m')/ 2>/dev/null || true
    fi
done

# 整理记忆文件（按月份）
echo "💭 整理记忆文件..."
for file in memory/*.md; do
    if [ -f "$file" ]; then
        filename=$(basename "$file")
        if [[ "$filename" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}\.md$ ]]; then
            month=$(echo "$filename" | cut -d'-' -f1,2)
            mv -n "$file" memory/$month/ 2>/dev/null || true
        fi
    fi
done

# 整理 C++ 文件
echo "💻 整理 C++ 学习文件..."
if [ -d "$HOME/cpp" ]; then
    # 复制 cpp 文件到学习目录
    cp -rn "$HOME/cpp" cpp-learning/ 2>/dev/null || true
fi

echo "✅ 文件整理完成！"
echo ""
echo "📁 目录结构:"
tree -L 2 -d "$WORKSPACE" 2>/dev/null || find "$WORKSPACE" -maxdepth 2 -type d | head -20
