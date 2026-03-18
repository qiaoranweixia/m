# 📦 GitHub 仓库上传指南

**创建时间**: 2026-03-18 16:20 UTC

---

## 🎯 目标

将所有**记录文档**、**记忆文档**和**cpp 学习文件**每天自动上传到 GitHub 仓库。

---

## 📁 文件结构

```
openclaw-workspace/
├── docs/                       # 文档目录
│   ├── dev-flow/              # 开发流程
│   │   ├── DEV-FLOW.md
│   │   └── PROJECT-DASHBOARD.md
│   ├── records/               # 流程记录（按日期分类）
│   │   ├── 2026-03/
│   │   │   ├── 需求-20260318-001.md
│   │   │   ├── 设计-20260318-001.md
│   │   │   └── 开发日志 -20260318.md
│   │   └── 2026-04/
│   └── memory/                # 记忆文档（按日期）
│       ├── 2026-03/
│       │   └── 2026-03-18.md
│       └── 2026-04/
│
├── cpp-learning/              # C++ 学习文件
│   ├── projects/              # 项目代码
│   ├── exercises/             # 练习题
│   └── notes/                 # 学习笔记
│
└── scripts/
    └── daily-upload.sh        # 每日自动上传
```

---

## 🚀 设置步骤

### 1. 在 GitHub 创建仓库

1. 访问 https://github.com/new
2. 仓库名：**`openclaw-records`** 或 **`daily-learning`**
3. 描述：OpenClaw 工作区记录和记忆文档
4. 公开或私有均可
5. **不要**初始化 README、.gitignore 或 license
6. 点击 "Create repository"

### 2. 配置本地 Git

```bash
cd ~/openclaw-workspace

# 配置 Git 用户信息（如果没有）
git config user.name "qiaoranweixia"
git config user.email "你的 GitHub 邮箱"

# 添加远程仓库
git remote add origin git@github.com:qiaoranweixia/openclaw-records.git
```

### 3. 首次上传

```bash
cd ~/openclaw-workspace

# 添加所有文件
git add docs/ records/ memory/ cpp-learning/ scripts/

# 提交
git commit -m "feat: 初始化项目结构和文档"

# 推送
git push -u origin main
```

### 4. 设置每日自动上传

```bash
# 编辑 crontab
crontab -e

# 添加以下行（每天 23:00 自动上传）
0 23 * * * /home/kali/openclaw-workspace/scripts/daily-upload.sh
```

---

## 📋 文件分类规则

### 开发流程文档
- **位置**: `docs/dev-flow/`
- **内容**: 
  - `DEV-FLOW.md` - 7 阶段开发流程
  - `PROJECT-DASHBOARD.md` - 项目管理面板

### 流程记录
- **位置**: `records/YYYY-MM/`
- **命名**: `类型-YYYYMMDD-序号.md`
- **类型**:
  - 需求 - 需求文档
  - 设计 - 设计文档
  - 开发日志 - 开发日志
  - 审核报告 - 审核报告
  - 测试报告 - 测试报告
  - 决策 - 决策记录

### 记忆文档
- **位置**: `memory/YYYY-MM/`
- **命名**: `YYYY-MM-DD.md`
- **内容**: 每日记忆和重要事件

### C++ 学习文件
- **位置**: `cpp-learning/`
- **子目录**:
  - `projects/` - 完整项目
  - `exercises/` - 练习题
  - `notes/` - 学习笔记

---

## ⏰ 自动化流程

### 每日自动上传脚本

**脚本位置**: `scripts/daily-upload.sh`

**执行时间**: 每天 23:00

**功能**:
1. 检查新文件（records/ 和 memory/）
2. 自动提交
3. 推送到 GitHub
4. 记录日志

**日志位置**: `logs/upload-YYYY-MM-DD.log`

---

## 🔧 常用命令

### 手动上传
```bash
cd ~/openclaw-workspace
./scripts/daily-upload.sh
```

### 查看上传日志
```bash
tail -f ~/openclaw-workspace/logs/upload-$(date '+%Y-%m-%d').log
```

### 检查 Git 状态
```bash
cd ~/openclaw-workspace
git status
```

### 查看远程仓库
```bash
git remote -v
```

---

## 📊 上传内容

### 每天自动上传
- ✅ `records/` - 当日流程记录
- ✅ `memory/` - 当日记忆文档
- ✅ `scripts/` - 脚本更新

### 手动上传
- ✅ `docs/` - 文档更新
- ✅ `cpp-learning/` - C++ 学习文件
- ✅ 其他新文件

---

## ⚠️ 注意事项

1. **首次设置**需要手动在 GitHub 创建仓库
2. **SSH 密钥**需要提前配置好
3. **Cron 任务**需要用户有权限
4. **网络连接**上传时需要联网

---

## 🎯 完成标志

- [ ] GitHub 仓库已创建
- [ ] 本地 Git 已配置
- [ ] 首次上传成功
- [ ] Cron 任务已设置
- [ ] 每日自动上传正常运行

---

*等待用户在 GitHub 创建仓库后执行首次上传*
