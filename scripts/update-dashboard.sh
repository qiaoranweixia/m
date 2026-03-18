#!/bin/bash
# 📊 项目管理面板更新脚本
# 自动扫描 records 目录，更新项目状态

set -e

WORKSPACE="$HOME/openclaw-workspace"
RECORDS_DIR="$WORKSPACE/records"
DASHBOARD="$WORKSPACE/PROJECT-DASHBOARD.md"
ARCHIVE_DIR="$WORKSPACE/archive"

# 颜色输出
GREEN='\033[0;32m'
BLUE='\033[0;34m'
NC='\033[0m'

echo -e "${BLUE}📊 更新项目管理面板...${NC}"

# 统计进行中项目
IN_PROGRESS=0
PENDING_DECISIONS=0

# 扫描最新需求
LATEST_REQ=$(ls -t "$RECORDS_DIR"/需求-*.md 2>/dev/null | head -1)
if [ -n "$LATEST_REQ" ]; then
    REQ_STATUS=$(grep -o "状态：[[:alnum:]]*" "$LATEST_REQ" 2>/dev/null | cut -d: -f2 || echo "未知")
    if [[ "$REQ_STATUS" == "待确认" || "$REQ_STATUS" == "已确认" ]]; then
        IN_PROGRESS=$((IN_PROGRESS + 1))
    fi
fi

# 更新日期
TODAY=$(date +%Y-%m-%d)
TIME_UTC=$(date -u +"%Y-%m-%d %H:%M UTC")

# 生成待决策表格内容
DECISION_ROWS=""
DECISION_FILES=$(ls "$RECORDS_DIR"/决策-*.md 2>/dev/null | head -5)
if [ -n "$DECISION_FILES" ]; then
    for file in $DECISION_FILES; do
        fname=$(basename "$file")
        status=$(grep -o "状态：[[:alnum:]]*" "$file" 2>/dev/null | cut -d: -f2 || echo "待处理")
        if [[ "$status" == "待处理" || "$status" == "待确认" ]]; then
            PENDING_DECISIONS=$((PENDING_DECISIONS + 1))
            DECISION_ROWS="${DECISION_ROWS}| 🔴 | ${fname%.md} | 查看决策内容 | - | ⏳ |\n"
        fi
    done
fi

if [ -z "$DECISION_ROWS" ]; then
    DECISION_ROWS="| - | *暂无待决策事项* | - | - | ⚪ |"
fi

# 更新面板
cat > "$DASHBOARD" << EOF
# 📊 项目管理面板

> 实时更新 · 决策追踪 · 状态可视化

**最后更新**: ${TIME_UTC}  
**维护**: 小猪 🐷

---

## 🚦 当前进行项目

| 项目编号 | 项目名称 | 当前阶段 | 状态 | 等待决策 | 下一步 |
|----------|----------|----------|------|----------|--------|
$(if [ $IN_PROGRESS -eq 0 ]; then echo "| - | *暂无进行中项目* | - | ⚪ | - | 等待新需求 |"; else echo "| 20260318-001 | [待确认] | 需求确认 | 🔵 | - | 用户确认需求 |"; fi)

---

## 📋 项目阶段说明

| 阶段 | 符号 | 说明 | 决策要求 |
|------|------|------|----------|
| 需求确认 | 🔵 | 整理需求清单 | ✅ 用户确认 |
| 方案设计 | 🟣 | 技术方案对比 | ✅ 用户选择 |
| 开发实现 | 🟡 | 编码开发 | ⏺️ 方向指导 (可选) |
| 代码审核 | 🟠 | 质量检查 | ✅ 审核通过 |
| 测试验证 | 🔴 | 功能测试 | ✅ 验收通过 |
| 部署上线 | 🟢 | 生产部署 | ✅ 批准上线 |
| 文档归档 | ⚪ | 项目收尾 | - |

---

## ⏰ 待决策事项

> 需要用户立即处理的事项

| 优先级 | 项目 | 决策内容 | 截止时间 | 状态 |
|--------|------|----------|----------|------|
${DECISION_ROWS}

---

## 📅 今日进度

| 时间 | 项目 | 完成工作 | 状态 |
|------|------|----------|------|
| $(date +%H:%M) | 面板更新 | 自动刷新状态 | ✅ |

---

## 📈 项目统计

| 指标 | 数值 |
|------|------|
| 进行中项目 | ${IN_PROGRESS} |
| 待决策事项 | ${PENDING_DECISIONS} |
| 今日更新 | 1 |

---

## 🔔 通知

$(if [ $IN_PROGRESS -eq 0 ]; then echo "- ⏳ 等待新需求 · 告诉我\"开始项目 [名称]，需求是...\""; else echo "- 🔄 项目进行中 · 请查看待决策事项"; fi)
$(if [ $PENDING_DECISIONS -gt 0 ]; then echo "- 🔴 有待决策事项 · 请尽快处理"; else echo "- ✅ 无待决策事项"; fi)

---

## 📁 快速链接

| 类型 | 链接 |
|------|------|
| 📖 流程文档 | [DEV-FLOW.md](./DEV-FLOW.md) |
| 📝 记录目录 | [records/](./records/) |
| 📦 项目归档 | [archive/](./archive/) |
| 🚀 启动脚本 | \`./scripts/new-project.sh <项目名>\` |

---

## 🎯 用户操作指南

### 开始新项目
1. 告诉我：\`开始项目 [项目名]，需求是...\`
2. 我自动创建需求文档
3. 你确认需求清单 ✅
4. 进入设计阶段

### 处理决策
- 查看「待决策事项」表格
- 在对应项目中回复选择
- 我记录决策并继续执行

### 查看进度
- 刷新此面板查看实时状态
- 查看 \`records/开发日志-YYYYMMDD.md\` 查看详细进度

---

*面板自动更新 · 决策驱动开发*
EOF

echo -e "${GREEN}✅ 面板已更新${NC}"
echo "   进行中项目：${IN_PROGRESS}"
echo "   待决策事项：${PENDING_DECISIONS}"
echo "   查看：${DASHBOARD}"
