# 股票数据源 API 参考

## 新浪财经 (A 股/港股)

### 接口

```
https://hq.sinajs.cn/rn={timestamp}/list={symbol}
```

### 参数

- `rn`: 时间戳（毫秒），用于防止缓存
- `symbol`: 股票代码
  - A 股：`sh600519`, `sz000001`
  - 港股：`hk0700`, `hk9988`

### 响应格式

```javascript
var hq_str_sh600519="贵州茅台，2050.00,1980.00,2055.00,2060.00,2040.00,2055.00,2045.00,..."
```

### 字段解析

| 索引 | 字段 | 说明 |
|------|------|------|
| 0 | name | 股票名称 |
| 1 | open | 今日开盘价 |
| 2 | prev_close | 昨日收盘价 |
| 3 | current | 当前价格 |
| 4 | high | 今日最高价 |
| 5 | low | 今日最低价 |
| 31 | date | 日期 (YYYY-MM-DD) |
| 32 | time | 时间 (HH:MM:SS) |

### 涨跌计算

```python
change = current - prev_close
change_pct = (change / prev_close) * 100
```

---

## Yahoo Finance (美股/港股)

### 接口

```
https://query1.finance.yahoo.com/v8/finance/chart/{symbol}?interval=1d&range=1d
```

### 参数

- `symbol`: 股票代码
  - 美股：`AAPL`, `GOOGL`, `TSLA`
  - 港股：`0700.HK`, `9988.HK`

### 响应结构

```json
{
  "chart": {
    "result": [{
      "meta": {
        "symbol": "AAPL",
        "regularMarketPrice": 175.50,
        "previousClose": 173.00,
        "regularMarketOpen": 174.00,
        "regularMarketDayHigh": 176.00,
        "regularMarketDayLow": 173.50
      }
    }]
  }
}
```

---

## 交易时间

### A 股 (北京时间 UTC+8)

- 早盘：09:30 - 11:30
- 午盘：13:00 - 15:00
- 周末及法定节假日休市

### 港股 (北京时间 UTC+8)

- 早盘：09:30 - 12:00
- 午盘：13:00 - 16:00

### 美股 (东部时间 UTC-5/UTC-4)

- 常规交易：09:30 - 16:00 ET
- 盘前：04:00 - 09:30 ET
- 盘后：16:00 - 20:00 ET

---

## 请求限制

- 新浪财经：无严格限制，建议间隔≥1 秒
- Yahoo Finance：建议间隔≥5 秒
- 批量查询：单次不超过 10 只股票
