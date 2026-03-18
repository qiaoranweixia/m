# 📊 项目管理面板安装指南

## 已创建的文件

```
openclaw-workspace/
├── PROJECT-DASHBOARD.md              # 主面板文件
├── DEV-FLOW.md                       # 开发流程文档
├── scripts/
│   ├── new-project.sh                # 新项目启动脚本
│   └── update-dashboard.sh           # 面板更新脚本
├── records/                          # 流程记录目录
│   ├── README.md
│   ├── 模板 - 需求文档.md
│   ├── 模板 - 设计方案.md
│   ├── 模板 - 开发日志.md
│   ├── 模板 - 审核报告.md
│   ├── 模板 - 测试报告.md
│   └── 模板 - 决策记录.md
├── archive/                          # 项目归档目录
└── skills/
    └── project-dashboard/            # 面板技能
        ├── SKILL.md                  # 技能定义
        ├── tool.md                   # 工具说明
        ├── dashboard-panel.ts        # UI 组件
        └── dashboard-api.js          # API 端点
```

---

## 🎯 方式一：使用 Markdown 面板（立即可用）

**最简单的方式** - 直接在控制 UI 中打开 Markdown 文件：

1. 打开 OpenClaw 控制 UI
2. 访问：`https://192.168.0.106:8443/workspace/PROJECT-DASHBOARD.md`
3. 添加到书签

**优点**: 
- ✅ 无需配置，立即可用
- ✅ 自动刷新（每小时）
- ✅ 支持 Markdown 渲染

**缺点**:
- ⚠️ 不是原生 UI 组件

---

## 🎯 方式二：集成到控制 UI 菜单（需要配置）

### 步骤 1: 启用技能

在 OpenClaw 配置文件中添加技能：

```bash
# 编辑配置文件
nano ~/.openclaw/openclaw.json
```

在 `skills.entries` 中添加：

```json
"skills": {
  "entries": {
    "goplaces": { "apiKey": "j" },
    "feishu-doc": { "enabled": true },
    "project-dashboard": { "enabled": true }
  }
}
```

### 步骤 2: 重启网关

```bash
openclaw gateway restart
```

### 步骤 3: 访问面板

打开控制 UI，左侧菜单应该会出现「📊 项目管理」选项。

---

## 🎯 方式三：使用 Canvas 展示（推荐）

创建一个 Canvas 页面来展示面板：

### 创建 Canvas 配置

```bash
cat > ~/openclaw-workspace/skills/project-dashboard/canvas.json << 'EOF'
{
  "name": "项目管理面板",
  "route": "/dashboard",
  "component": "project-dashboard-panel",
  "icon": "dashboard",
  "title": "📊 项目管理"
}
EOF
```

### 添加到控制 UI 路由

编辑控制 UI 配置（需要找到前端配置文件）。

---

## 🚀 快速使用

### 查看面板

```bash
# 方式 1: 直接查看文件
cat ~/openclaw-workspace/PROJECT-DASHBOARD.md

# 方式 2: 运行更新脚本
bash ~/openclaw-workspace/scripts/update-dashboard.sh

# 方式 3: 在浏览器打开
https://192.168.0.106:8443/workspace/PROJECT-DASHBOARD.md
```

### 开始新项目

```bash
# 告诉我
"开始项目 [项目名]，需求是..."

# 或运行脚本
bash ~/openclaw-workspace/scripts/new-project.sh <项目名称>
```

### 更新面板

```bash
# 自动更新（每小时）
# 或手动更新
bash ~/openclaw-workspace/scripts/update-dashboard.sh
```

---

## 📋 当前状态

| 组件 | 状态 | 说明 |
|------|------|------|
| 面板文件 | ✅ 就绪 | `PROJECT-DASHBOARD.md` |
| 更新脚本 | ✅ 就绪 | 每小时自动运行 |
| 文档模板 | ✅ 就绪 | 6 个模板文件 |
| UI 组件 | ⚠️ 待集成 | 需要配置 OpenClaw |
| API 端点 | ⚠️ 待集成 | 需要添加到网关 |

---

## 🔧 故障排查

### 面板不显示

```bash
# 检查文件是否存在
ls -la ~/openclaw-workspace/PROJECT-DASHBOARD.md

# 手动运行更新脚本
bash ~/openclaw-workspace/scripts/update-dashboard.sh
```

### 数据不更新

```bash
# 检查 records 目录
ls -la ~/openclaw-workspace/records/

# 查看脚本日志
bash -x ~/openclaw-workspace/scripts/update-dashboard.sh
```

---

## 💡 建议

**推荐先用方式一（Markdown 面板）**，理由：

1. ✅ 无需修改 OpenClaw 配置
2. ✅ 立即可用
3. ✅ 功能完整
4. ✅ 支持 Markdown 渲染和表格

等 OpenClaw 官方支持自定义 UI 组件后，再迁移到方式二。

---

*维护：小猪 🐷*
