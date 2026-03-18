---
name: project-dashboard-tool
description: '项目管理面板工具 - 读取、更新、创建项目记录'
---

# 📊 项目管理面板工具

## 工具函数

### `getDashboard()`
获取当前项目管理面板状态

**返回**:
```json
{
  "projects": [],
  "decisions": [],
  "stats": {
    "inProgress": 0,
    "pendingDecisions": 0
  }
}
```

### `updateDashboard()`
刷新项目管理面板

**操作**:
1. 扫描 `records/` 目录
2. 更新项目状态
3. 检测待决策事项
4. 更新 `PROJECT-DASHBOARD.md`

### `startProject(name, requirements)`
开始新项目

**参数**:
- `name`: 项目名称
- `requirements`: 需求描述

**操作**:
1. 创建需求文档
2. 添加到面板
3. 返回确认信息

### `addDecision(projectId, decision)`
添加决策记录

**参数**:
- `projectId`: 项目编号
- `decision`: 决策内容

### `updateProjectStatus(projectId, stage, status)`
更新项目状态

**参数**:
- `projectId`: 项目编号
- `stage`: 阶段 (需求/设计/开发/审核/测试/部署/归档)
- `status`: 状态 (进行中/已完成/已阻塞)

## 使用示例

```javascript
// 获取面板状态
const dashboard = await tools['project-dashboard'].getDashboard();

// 开始新项目
await tools['project-dashboard'].startProject('feishu-integration', '飞书集成...');

// 更新项目状态
await tools['project-dashboard'].updateProjectStatus('20260318-001', '开发', '进行中');

// 添加决策
await tools['project-dashboard'].addDecision('20260318-001', '选择方案 A');
```

## 文件操作

所有操作都会同步到以下文件：

- `PROJECT-DASHBOARD.md` - 主面板
- `records/需求 -XXX.md` - 需求文档
- `records/设计 -XXX.md` - 设计文档
- `records/决策 -XXX.md` - 决策记录
- `records/开发日志 -XXX.md` - 开发日志
