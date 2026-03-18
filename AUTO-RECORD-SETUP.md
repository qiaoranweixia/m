# 🤖 自动记录系统配置

> 自动记录系统状态、端口变化和项目备份

---

## 📋 已配置的自动任务

### 1️⃣ 系统状态自动记录 ⏰

**频率**: 每小时 1 次

**内容**:
- ✅ 运行进程（Top 15）
- ✅ 开放端口列表
- ✅ 资源使用（内存/磁盘）
- ✅ OpenClaw 状态
- ✅ 活跃会话
- ✅ Cron 任务列表

**日志位置**: `/home/kali/openclaw-workspace/logs/system-record-YYYY-MM-DD.md`

**Cron ID**: `f29b3240-c36d-42fc-b5b9-02cb5671e4db`

---

### 2️⃣ 端口变化监控 🔌

**频率**: 每 5 分钟检查一次

**功能**:
- ✅ 检测新开放端口
- ✅ 检测关闭端口
- ✅ 记录进程信息
- ✅ 告警异常端口

**日志位置**: `/home/kali/openclaw-workspace/logs/port-changes.log`

**基准文件**: `/home/kali/openclaw-workspace/logs/last-ports.txt`

---

### 3️⃣ 项目自动备份 💾

**频率**: 每天凌晨 2 点

**备份内容**:
- ✅ OpenClaw 配置（~/.openclaw）
- ✅ 工作区文档（*.md）
- ✅ 控制面板记录
- ✅ 项目索引

**备份位置**: `/home/kali/backups/backup_YYYYMMDD_HHMMSS/`

**保留策略**: 自动清理 7 天前的备份

---

## 🚀 手动执行命令

### 手动记录系统状态
```bash
/home/kali/openclaw-workspace/scripts/auto-record.sh
```

### 手动检查端口变化
```bash
/home/kali/openclaw-workspace/scripts/port-monitor.sh
```

### 手动备份项目
```bash
/home/kali/openclaw-workspace/scripts/project-backup.sh
```

---

## 📊 查看记录

### 查看今日系统记录
```bash
cat /home/kali/openclaw-workspace/logs/system-record-$(date +%Y-%m-%d).md
```

### 查看端口变化历史
```bash
tail -50 /home/kali/openclaw-workspace/logs/port-changes.log
```

### 查看备份列表
```bash
ls -la /home/kali/backups/
```

### 恢复备份
```bash
# 找到备份目录
ls /home/kali/backups/

# 恢复配置
cp /home/kali/backups/backup_20260312_020000/.openclaw ~/.openclaw -r
```

---

## ⚙️ Cron 任务管理

### 查看所有 Cron
```bash
openclaw cron list
```

### 查看特定任务
```bash
openclaw cron runs --jobId f29b3240-c36d-42fc-b5b9-02cb5671e4db
```

### 手动触发记录
```bash
openclaw cron run --jobId f29b3240-c36d-42fc-b5b9-02cb5671e4db
```

### 禁用自动记录
```bash
openclaw cron update --jobId f29b3240-c36d-42fc-b5b9-02cb5671e4db --patch '{"enabled":false}'
```

### 启用自动记录
```bash
openclaw cron update --jobId f29b3240-c36d-42fc-b5b9-02cb5671e4db --patch '{"enabled":true}'
```

---

## 📝 记录格式示例

### 系统记录格式
```markdown
## ⏰ 记录时间：2026-03-12 11:00:00

---

### 📊 系统状态

#### 运行进程
[进程列表]

#### 开放端口
[端口列表]

#### 资源使用
[内存/磁盘]

#### OpenClaw 状态
[状态信息]

#### 活跃会话
[会话列表]

#### Cron 任务
[Cron 列表]

---
```

### 端口变化格式
```log
🔴 [2026-03-12 11:05:00] 新开放端口:
  + 3000 - 进程：next-server (PID: 12345)

🟢 [2026-03-12 11:10:00] 关闭端口:
  - 3001
```

---

## 🔔 告警机制

### 端口异常告警
当检测到以下情况时会记录告警：

1. **未知端口开放**
   - 非预期端口开放
   - 可疑进程监听

2. **关键端口关闭**
   - OpenClaw Gateway (8443)
   - 控制面板 (3000)

3. **端口频繁变化**
   - 1 分钟内变化超过 5 次

### 资源告警
- CPU 使用率 > 90%
- 内存使用率 > 90%
- 磁盘使用率 > 85%

---

## 🛠️ 故障排查

### 问题 1: 自动记录不执行

**检查**:
```bash
# 查看 Cron 状态
openclaw cron list

# 查看执行历史
openclaw cron runs --jobId f29b3240-c36d-42fc-b5b9-02cb5671e4db

# 检查脚本权限
ls -la /home/kali/openclaw-workspace/scripts/
```

**解决**:
```bash
# 手动触发
openclaw cron run --jobId f29b3240-c36d-42fc-b5b9-02cb5671e4db

# 重新赋予权限
chmod +x /home/kali/openclaw-workspace/scripts/*.sh
```

### 问题 2: 日志文件为空

**检查**:
```bash
# 查看日志目录
ls -la /home/kali/openclaw-workspace/logs/

# 手动执行脚本
/home/kali/openclaw-workspace/scripts/auto-record.sh
```

**解决**:
```bash
# 创建日志目录
mkdir -p /home/kali/openclaw-workspace/logs

# 测试脚本
bash -x /home/kali/openclaw-workspace/scripts/auto-record.sh
```

---

## 📋 最佳实践

### 1. 定期检查
```bash
# 每周查看端口变化
tail -100 /home/kali/openclaw-workspace/logs/port-changes.log

# 每天查看系统记录
cat /home/kali/openclaw-workspace/logs/system-record-$(date +%Y-%m-%d).md
```

### 2. 备份验证
```bash
# 每月验证备份完整性
ls -la /home/kali/backups/latest/
```

### 3. 日志清理
```bash
# 清理 30 天前的日志
find /home/kali/openclaw-workspace/logs -name "*.md" -mtime +30 -delete
```

---

## 🎯 自动记录范围

### ✅ 会自动记录的
- [x] 系统进程状态（每小时）
- [x] 开放端口列表（每小时）
- [x] 资源使用情况（每小时）
- [x] OpenClaw 状态（每小时）
- [x] 端口变化（实时检测）
- [x] 项目配置（每天备份）
- [x] Git 提交历史（Git 自动）

### ❌ 不会自动记录的
- [ ] 手动修改的配置文件
- [ ] 新增的 API 端点
- [ ] 功能变更说明
- [ ] 故障处理过程
- [ ] 项目文档更新

> **注意**: 配置变更、API 修改、功能新增等仍需要**手动更新** `PROJECT-RECORD.md`

---

## 📞 相关文档

- [PROJECT-STANDARD.md](../../projects/PROJECT-STANDARD.md) - 项目标准
- [PROJECT-RECORD.md](./PROJECT-RECORD.md) - 项目记录
- [QUICK-REFERENCE.md](../../QUICK-REFERENCE.md) - 快速参考

---

**配置时间**: 2026-03-12  
**维护人**: 小猪 🐷  
**版本**: v1.0
