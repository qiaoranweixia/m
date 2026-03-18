---
name: project-dashboard
description: '项目管理面板 - 企业化开发流程追踪，显示项目进度、待决策事项、开发日志。用户只做关键决策，AI 自动执行和留档。'
metadata:
  {
    "openclaw": { "emoji": "📊", "ui": { "page": "project-dashboard", "title": "项目管理", "icon": "dashboard" } },
  }
---

# 📊 项目管理面板技能

## 功能说明

此技能在 OpenClaw 控制 UI 中添加一个项目管理面板页面，用于：

1. **追踪项目进度** - 实时显示所有项目的当前阶段
2. **待决策事项** - 高亮显示需要用户决策的内容
3. **开发日志** - 自动记录每个步骤的执行情况
4. **文档归档** - 完整的项目档案管理

## 使用方式

### 在控制 UI 中

1. 打开 OpenClaw 控制面板
2. 点击左侧菜单「项目管理」或「📊 项目管理」
3. 查看实时面板

### 通过聊天命令

```
/panel show          # 显示当前面板
/panel update        # 手动刷新面板
/panel project start <名称> <需求>  # 开始新项目
/panel decision <ID> <选择>         # 做决策
```

## 数据来源

面板数据来自工作区的以下文件：

- `PROJECT-DASHBOARD.md` - 主面板状态
- `DEV-FLOW.md` - 流程文档
- `records/` - 所有流程记录
- `archive/` - 已完成项目归档

## 自动更新

- 每小时自动刷新一次
- 有新决策事项时立即通知
- 阶段变更时更新状态

## 项目阶段

| 阶段 | 符号 | 决策要求 |
|------|------|----------|
| 需求确认 | 🔵 | ✅ 用户确认 |
| 方案设计 | 🟣 | ✅ 用户选择 |
| 开发实现 | 🟡 | ⏺️ 方向指导 |
| 代码审核 | 🟠 | ✅ 审核通过 |
| 测试验证 | 🔴 | ✅ 验收通过 |
| 部署上线 | 🟢 | ✅ 批准上线 |
| 文档归档 | ⚪ | - |

## 相关文件

- 技能位置：`~/openclaw-workspace/skills/project-dashboard/`
- 面板脚本：`~/openclaw-workspace/scripts/update-dashboard.sh`
- 流程文档：`~/openclaw-workspace/DEV-FLOW.md`
