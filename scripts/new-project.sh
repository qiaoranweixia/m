#!/bin/bash
# 🚀 新项目快速启动脚本

set -e

if [ -z "$1" ]; then
    echo "用法：$0 <项目名称>"
    echo "示例：$0 feishu-integration"
    exit 1
fi

PROJECT_NAME="$1"
DATE=$(date +%Y%m%d)
PROJECT_DIR="$HOME/openclaw-workspace/archive/${PROJECT_NAME}-${DATE}"
RECORDS_DIR="$HOME/openclaw-workspace/records"

echo "🚀 创建新项目：$PROJECT_NAME"
echo ""

# 创建项目目录
mkdir -p "$PROJECT_DIR"
mkdir -p "$RECORDS_DIR"

# 复制模板
cp "$RECORDS_DIR/模板 - 需求文档.md" "$RECORDS_DIR/需求-${DATE}-001.md"
cp "$RECORDS_DIR/模板 - 设计方案.md" "$RECORDS_DIR/设计-${DATE}-001.md"
cp "$RECORDS_DIR/模板 - 开发日志.md" "$RECORDS_DIR/开发日志-${DATE}.md"

echo "✅ 项目结构已创建:"
echo ""
echo "📁 $PROJECT_DIR/"
echo "   └── [项目文件将放在这里]"
echo ""
echo "📁 $RECORDS_DIR/"
echo "   ├── 需求-${DATE}-001.md  ← 从这里开始填写需求"
echo "   ├── 设计-${DATE}-001.md"
echo "   └── 开发日志-${DATE}.md"
echo ""
echo "📋 下一步:"
echo "   1. 编辑 records/需求-${DATE}-001.md 填写需求"
echo "   2. 等待用户确认需求"
echo "   3. 开始设计阶段"
echo ""
echo "🎯 项目编号：${DATE}-001"
