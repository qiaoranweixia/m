# 📋 OpenClaw 工作区 项目记录

> OpenClaw AI 助手的主工作区和技能开发环境

---

## 🎯 项目信息

| 项目 | 内容 |
|------|------|
| **名称** | OpenClaw Workspace |
| **路径** | `/home/kali/openclaw-workspace` |
| **Git 仓库** | 本地 Git (main 分支) |
| **创建日期** | 2026-03-07 |
| **创建人** | 老爸 |
| **当前状态** | 🟢 活跃使用 |
| **负责人** | 老爸 |
| **AI 助手** | 小猪 🐷 |

---

## 📋 项目描述

### 用途
OpenClaw AI 助手的主工作区，包含配置文件、技能开发、记忆系统和项目文档。

### 功能列表

#### ✅ 核心功能
- [x] AI 助手人格配置（SOUL.md, IDENTITY.md）
- [x] 用户配置（USER.md）
- [x] 记忆系统（MEMORY.md + memory/）
- [x] 心跳任务（HEARTBEAT.md）
- [x] 自定义技能开发

#### ✅ 已开发技能
- [x] **github-repo-search** - GitHub 仓库搜索
- [x] **stock-monitor** - 股票价格监控

#### 🔄 开发中
- [ ] 安全审计技能
- [ ] Playwright 自动化
- [ ] Tavily 搜索集成

### 技术栈

| 类型 | 技术 | 版本 |
|------|------|------|
| **框架** | OpenClaw | 2026.3.11 |
| **运行时** | Node.js | 22.12.0 |
| **语言** | TypeScript/JavaScript | - |
| **包管理** | npm | 10.9.0 |

---

## 🚀 快速启动

### 查看状态
```bash
openclaw status
```

### 启动 Gateway
```bash
openclaw gateway start
```

### 重启 Gateway
```bash
openclaw gateway restart
```

### 查看版本
```bash
openclaw --version
```

---

## 📊 配置信息

### 端口使用

| 端口 | 协议 | 服务 | 进程 | 状态 | 说明 |
|------|------|------|------|------|------|
| 8443 | TCP | Gateway | openclaw-gateway | 🟢 | OpenClaw 主服务 |
| 8765 | TCP | Control | openclaw-gateway | 🟢 | 控制 UI |
| 8767 | TCP | Internal | openclaw-gateway | 🟢 | 内部通信 |
| 8768 | TCP | Internal | openclaw-gateway | 🟢 | 内部通信 |

### 配置文件

| 文件 | 位置 | 说明 |
|------|------|------|
| `openclaw.json` | `~/.openclaw/` | 主配置文件 |
| `SOUL.md` | 工作区根目录 | AI 人格配置 |
| `IDENTITY.md` | 工作区根目录 | AI 身份信息 |
| `USER.md` | 工作区根目录 | 用户信息 |
| `AGENTS.md` | 工作区根目录 | Agent 行为规范 |
| `TOOLS.md` | 工作区根目录 | 工具配置 |
| `HEARTBEAT.md` | 工作区根目录 | 心跳任务 |

### 环境变量

| 变量 | 说明 | 值 |
|------|------|-----|
| `OPENCLAW_WORKSPACE` | 工作区路径 | `/home/kali/openclaw-workspace` |

---

## 📦 目录结构

```
openclaw-workspace/
├── SOUL.md                 # AI 人格配置
├── IDENTITY.md             # AI 身份信息
├── USER.md                 # 用户信息
├── AGENTS.md               # Agent 行为规范
├── TOOLS.md                # 工具配置
├── HEARTBEAT.md            # 心跳任务
├── BOOTSTRAP.md            # 启动引导（已删除）
├── memory/                 # 记忆系统
│   ├── YYYY-MM-DD.md       # 每日记忆
│   └── heartbeat-state.json # 心跳状态
├── skills/                 # 自定义技能
│   ├── github-repo-search/
│   │   ├── SKILL.md
│   │   ├── scripts/
│   │   └── references/
│   └── stock-monitor/
│       ├── SKILL.md
│       ├── scripts/
│       └── references/
├── stm32-blink/            # STM32 LED 项目 [Git]
└── stm32-car/              # STM32 小车项目 [Git]
```

---

## 🔌 技能开发

### github-repo-search

**用途**: 搜索 GitHub 开源项目

**功能**:
- 关键词搜索
- 按语言/主题/star 数筛选
- 排序和分页

**API**:
- 数据源：GitHub API
- 无需 API 密钥（公开搜索）

**文件**:
```
skills/github-repo-search/
├── SKILL.md              # 技能说明
├── scripts/
│   └── search.py         # 搜索脚本
└── references/
    └── api.md            # API 文档
```

---

### stock-monitor

**用途**: 股票价格监控和提醒

**功能**:
- A 股（沪深）实时价格
- 港股实时价格
- 美股实时价格
- 涨跌幅计算
- 价格提醒设置
- 定时监控任务

**数据源**:
- 新浪财经 API
- Yahoo Finance API

**文件**:
```
skills/stock-monitor/
├── SKILL.md              # 技能说明
├── scripts/
│   └── fetch_stock.py    # 股价获取脚本
└── references/
    └── api.md            # API 文档
```

---

## 📊 记忆系统

### 结构

| 文件 | 用途 | 更新频率 |
|------|------|----------|
| `MEMORY.md` | 长期记忆 | 定期整理 |
| `memory/YYYY-MM-DD.md` | 每日记忆 | 每天 |
| `memory/heartbeat-state.json` | 心跳状态 | 自动 |

### 记录内容

- 重要决策
- 项目进展
- 用户偏好
- 经验教训
- 待办事项

---

## 🛠️ 维护记录

### 2026-03-12
- ✅ 更新 OpenClaw 到 v2026.3.11
- ✅ 重命名工作区路径（去掉 Windows 风格）
- ✅ 配置 Git 仓库
- ✅ 创建项目记录文档

### 2026-03-11
- ✅ 创建控制面板项目
- ✅ 开发端口扫描功能
- ✅ 开发进程终止功能

### 2026-03-10
- ✅ 开发股票监控技能
- ✅ 开发 GitHub 搜索技能

### 2026-03-07
- ✅ 初始配置 OpenClaw
- ✅ 创建 AI 人格配置

---

## 🔧 常见问题

### 问题 1: Gateway 启动失败

**现象**: `openclaw gateway start` 无响应

**解决**:
```bash
# 检查端口占用
lsof -i :8443

# 强制重启
openclaw gateway restart
```

### 问题 2: 技能不生效

**现象**: 技能创建后无法使用

**解决**:
```bash
# 检查技能配置
cat skills/<skill-name>/SKILL.md

# 重启 Gateway
openclaw gateway restart
```

### 问题 3: 记忆系统不可用

**现象**: `memory_search` 返回错误

**解决**:
```bash
# 检查 SQLite 支持
node -e "require('node:sqlite')"

# 检查 embedding 配置
cat ~/.openclaw/openclaw.json | grep -A5 embedding
```

---

## 📝 变更日志

### 2026-03-12
- 🎉 OpenClaw 更新到 v2026.3.11
- 🏠 工作区路径标准化
- 📚 创建完整项目文档

### 2026-03-11
- 🎛️ 创建控制面板项目
- 🔌 端口管理功能

### 2026-03-10
- 📈 股票监控技能
- 🔍 GitHub 搜索技能

### 2026-03-07
- 🐷 OpenClaw 初始配置
- 📁 工作区建立

---

## 🔗 相关链接

- [OpenClaw 文档](https://docs.openclaw.ai)
- [GitHub](https://github.com/openclaw/openclaw)
- [Discord 社区](https://discord.com/invite/clawd)
- [技能中心](https://clawhub.com)

---

## 📋 检查清单

### 每日检查
```
□ Gateway 运行正常
□ 心跳任务执行
□ 记忆系统更新
```

### 每周检查
```
□ 查看日志
□ 清理临时文件
□ 备份配置
```

### 每月检查
```
□ 更新 OpenClaw
□ 检查安全更新
□ 整理记忆文件
```

---

**创建时间**: 2026-03-12  
**最后更新**: 2026-03-12  
**维护人**: 老爸 + 小猪 🐷  
**版本**: v1.0
