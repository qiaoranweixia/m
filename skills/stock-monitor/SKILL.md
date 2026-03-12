---
name: stock-monitor
description: 股票价格监控和提醒。支持 A 股（沪深）、港股、美股实时价格查询、涨跌幅计算、价格提醒设置、定时监控任务。使用新浪财经和 Yahoo Finance 数据源。
---

# 股票监控 Skill

实时监控股票价格，设置涨跌提醒，自动记录历史数据。

## 快速开始

### 查询单只股票

```bash
python scripts/fetch_stock.py sh600519
```

### 查询多只股票

```bash
python scripts/fetch_stock.py sh600519 sz000001 hk0700 usAAPL
```

### 股票代码格式

| 市场 | 前缀 | 示例 | 说明 |
|------|------|------|------|
| A 股 - 上海 | `sh` | `sh600519` | 贵州茅台 |
| A 股 - 深圳 | `sz` | `sz000001` | 平安银行 |
| 港股 | `hk` | `hk0700` | 腾讯控股 |
| 美股 | `us` | `usAAPL` | 苹果公司 |

## 核心功能

### 1. 实时价格查询

使用 `fetch_stock.py` 脚本获取实时行情：

```bash
cd skills/stock-monitor
python scripts/fetch_stock.py <股票代码>
```

输出包含：
- 当前价格
- 涨跌额
- 涨跌幅
- 开盘价、最高价、最低价

### 2. 设置价格提醒

创建监控配置文件 `watchlist.json`：

```json
{
  "stocks": [
    {
      "symbol": "sh600519",
      "name": "贵州茅台",
      "alert_above": 2100,
      "alert_below": 1900
    },
    {
      "symbol": "usAAPL",
      "name": "苹果",
      "alert_pct_above": 5,
      "alert_pct_below": -5
    }
  ],
  "notify_channel": "webchat"
}
```

### 3. 定时监控任务

使用 `cron` 设置定期检查：

```json
{
  "name": "股票监控 - 每 30 分钟",
  "schedule": {
    "kind": "every",
    "everyMs": 1800000
  },
  "payload": {
    "kind": "systemEvent",
    "text": "检查股票价格提醒"
  },
  "sessionTarget": "main"
}
```

### 4. 记录历史数据

创建 `data/` 目录保存历史快照：

```bash
mkdir -p data
python scripts/fetch_stock.py sh600519 >> data/$(date +%Y%m%d).log
```

## 数据源

- **A 股/港股**: 新浪财经 (hq.sinajs.cn) - 实时数据
- **美股/港股**: Yahoo Finance - 实时数据

## 使用场景

1. **开盘前检查**: 设置 9:00 定时任务，查看隔夜美股影响
2. **盘中监控**: 每 30 分钟检查持仓股票
3. **价格提醒**: 设置关键价位通知
4. **收盘复盘**: 记录每日收盘价

## 相关文件

- `scripts/fetch_stock.py` - 核心抓取脚本
- `references/api.md` - 数据源 API 文档
- `data/` - 历史数据目录（需手动创建）

## 注意事项

1. A 股交易时间：9:30-11:30, 13:00-15:00
2. 非交易时间获取的是收盘价
3. 港股/美股时差注意换算
4. 避免高频请求（建议间隔≥30 秒）
