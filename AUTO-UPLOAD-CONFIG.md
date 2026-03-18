# 📦 自动上传配置说明

**配置时间**: 2026-03-18 16:30 UTC

---

## 🎯 自动上传机制

### 触发时机

#### 1. 任务完成后自动上传
- **触发**: 每次系统自动记录完成时
- **脚本**: `scripts/auto-upload-on-complete.sh`
- **内容**: 新的记录文件和记忆文档
- **日志**: `logs/auto-upload-YYYY-MM-DD.log`

#### 2. 每日结束自动上传
- **触发**: 每天 23:00（通过 Cron）
- **脚本**: `scripts/daily-end-upload.sh`
- **内容**: 当日所有新文件
- **日志**: `logs/daily-upload-YYYY-MM-DD.log`

---

## 📁 脚本说明

### auto-upload-on-complete.sh
**用途**: 任务完成后立即上传

**功能**:
- ✅ 检查 Git 仓库
- ✅ 检查远程仓库
- ✅ 添加新文件（records/, memory/）
- ✅ 自动提交
- ✅ 自动推送
- ✅ 记录日志

**特点**:
- 后台运行，不阻塞主任务
- 无新内容时自动跳过
- 失败不影响主任务

### daily-end-upload.sh
**用途**: 每日结束时的完整上传

**功能**:
- ✅ 添加所有新文件
- ✅ 生成每日总结
- ✅ 统计文件数量
- ✅ 提交并推送
- ✅ 详细日志

**特点**:
- 完整的每日备份
- 包含统计信息
- 失败有详细提示

### daily-upload.sh
**用途**: Cron 定时任务调用

**功能**: 与 daily-end-upload.sh 相同
**调用**: 通过 Cron 每天 23:00 执行

---

## ⏰ Cron 配置

### 编辑 Cron
```bash
crontab -e
```

### 添加任务
```bash
# 每日 23:00 自动上传
0 23 * * * /home/kali/openclaw-workspace/scripts/daily-end-upload.sh
```

### 验证 Cron
```bash
# 查看 Cron 任务
crontab -l

# 查看 Cron 日志
grep CRON /var/log/syslog | tail -20
```

---

## 📊 上传内容

### 自动上传的文件
- `records/` - 流程记录
  - 需求文档
  - 设计文档
  - 开发日志
  - 审核报告
  - 测试报告
  - 决策记录

- `memory/` - 记忆文档
  - 每日记忆
  - 重要事件

- `scripts/` - 脚本更新
  - auto-record.sh
  - daily-upload.sh
  - 其他新脚本

### 不上传的文件
- `node_modules/`
- `.git/`
- `logs/` (日志文件)
- 临时文件

---

## 🔧 手动操作

### 手动触发上传
```bash
# 任务完成上传
./scripts/auto-upload-on-complete.sh

# 每日结束上传
./scripts/daily-end-upload.sh

# 普通上传
./scripts/daily-upload.sh
```

### 查看上传状态
```bash
# 查看 Git 状态
cd ~/openclaw-workspace
git status

# 查看远程仓库
git remote -v

# 查看最新提交
git log --oneline -5
```

### 查看上传日志
```bash
# 今日上传日志
tail -f ~/openclaw-workspace/logs/auto-upload-$(date '+%Y-%m-%d').log

# 每日上传日志
tail -f ~/openclaw-workspace/logs/daily-upload-$(date '+%Y-%m-%d').log
```

---

## ⚠️ 注意事项

### 首次设置
1. **创建 GitHub 仓库**
2. **配置远程仓库**
   ```bash
   git remote add origin git@github.com:qiaoranweixia/openclaw-records.git
   ```
3. **首次推送**
   ```bash
   git push -u origin main
   ```

### SSH 密钥
确保已配置 GitHub SSH 密钥：
```bash
# 检查 SSH 密钥
ls -la ~/.ssh/id_rsa.pub

# 如果没有，生成并添加到 GitHub
ssh-keygen -t rsa -b 4096 -C "你的邮箱"
# 复制 ~/.ssh/id_rsa.pub 到 GitHub Settings → SSH Keys
```

### 网络问题
- 上传失败会自动记录日志
- 不影响主任务执行
- 下次上传时会重试

---

## 📈 日志格式

### 成功日志
```
=== 任务完成自动上传 2026-03-18 16:30:00 ===
📝 添加新文件...
💾 提交变更...
🚀 推送到 GitHub...
✅ 上传成功！
=== 上传完成 ===
```

### 无新内容
```
=== 任务完成自动上传 2026-03-18 16:30:00 ===
📝 添加新文件...
✅ 无新内容，跳过上传
```

### 失败日志
```
=== 任务完成自动上传 2026-03-18 16:30:00 ===
📝 添加新文件...
💾 提交变更...
🚀 推送到 GitHub...
⚠️ 上传失败（可能是网络问题），已记录日志
```

---

## 🎯 完成标志

- [x] 自动上传脚本已创建
- [x] 每日上传脚本已创建
- [x] 已集成到自动记录
- [ ] GitHub 仓库已创建
- [ ] 远程仓库已配置
- [ ] Cron 任务已设置
- [ ] 测试上传成功

---

*等待用户在 GitHub 创建仓库后执行首次上传*
