---
name: github-repo-search
description: GitHub 仓库搜索工具。支持关键词搜索、按语言/主题/star 数筛选、排序和分页。用于发现开源项目、查找代码示例、寻找替代方案。
---

# GitHub 仓库搜索 Skill

快速搜索 GitHub 上的开源项目，支持多种筛选条件。

## 快速开始

### 基础搜索

```bash
python scripts/search.py "machine learning"
```

### 按语言筛选

```bash
python scripts/search.py "web framework" --language Python
python scripts/search.py "ui component" --language TypeScript
```

### 按 Star 数筛选

```bash
python scripts/search.py "awesome list" --stars 1000
python scripts/search.py "cli tool" --stars 500 --limit 20
```

### 按主题筛选

```bash
python scripts/search.py "react" --topic component
python scripts/search.py "api" --topic rest
```

## 命令行选项

| 选项 | 说明 | 示例 |
|------|------|------|
| `--language` | 编程语言 | `--language Python` |
| `--topic` | 主题标签 | `--topic machine-learning` |
| `--stars` | 最小 star 数 | `--stars 1000` |
| `--forks` | 最小 fork 数 | `--forks 100` |
| `--limit` | 结果数量 (1-100) | `--limit 20` |
| `--sort` | 排序字段 | `--sort stars/forks/updated` |
| `--order` | 排序顺序 | `--order asc/desc` |
| `--user` | 指定用户 | `--user torvalds` |
| `--org` | 指定组织 | `--google` |
| `--json` | JSON 格式输出 | `--json` |

## 使用场景

### 1. 寻找开源替代方案

```bash
python scripts/search.py "photoshop alternative" --stars 500
```

### 2. 查找代码示例/模板

```bash
python scripts/search.py "boilerplate" --language Python --stars 100
python scripts/search.py "starter template" --topic react
```

### 3. 发现优质项目

```bash
python scripts/search.py "awesome" --stars 5000 --sort stars --limit 10
```

### 4. 查找特定用户的仓库

```bash
python scripts/search.py "" --user facebook
python scripts/search.py "ml" --user google
```

### 5. 按组织搜索

```bash
python scripts/search.py "api" --org microsoft
python scripts/search.py "tool" --org apache
```

## 输出格式

### 文本格式（默认）

```
1. owner/repo ⭐ 15,234 | 🔱 2,345
   📝 项目描述信息...
   💻 Python | 📅 更新：2026-03-10
   🔗 https://github.com/owner/repo
```

### JSON 格式

添加 `--json` 选项输出结构化数据，便于程序处理。

## API 限流

- **未认证**: 10 次/分钟
- **有 Token**: 30 次/分钟

设置环境变量提高限流：

```bash
export GITHUB_TOKEN=your_token_here
```

## 搜索语法

支持 GitHub 高级搜索语法：

```bash
# 组合搜索
python scripts/search.py "deep learning" --language Python --stars 1000

# 排除关键词（在查询中用 -）
python scripts/search.py "chat -javascript"

# 特定大小范围
python scripts/search.py "size:<1000"
```

## 相关文件

- `scripts/search.py` - 核心搜索脚本
- `references/api.md` - GitHub API 文档

## 注意事项

1. 搜索结果按相关性/排序字段返回
2. 最多返回 100 条结果（GitHub API 限制）
3. 搜索索引有延迟，新仓库可能不会立即出现
4. 私有仓库不会被搜索到
