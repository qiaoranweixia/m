#!/usr/bin/env python3
"""
股票数据抓取脚本
支持 A 股（新浪财经）、港股、美股（Yahoo Finance）

用法:
    python fetch_stock.py <股票代码> [股票代码 ...]
    
示例:
    python fetch_stock.py sh600519  # 贵州茅台
    python fetch_stock.py sz000001  # 平安银行
    python fetch_stock.py hk0700    # 腾讯控股
    python fetch_stock.py usAAPL    # 苹果公司
"""

import sys
import json
import urllib.request
import urllib.error
from datetime import datetime

# 数据源配置
SOURCES = {
    'sina': 'https://hq.sinajs.cn/rn={rn}/list={symbol}',
    'yahoo': 'https://query1.finance.yahoo.com/v8/finance/chart/{symbol}?interval=1d&range=1d'
}

def parse_a_stock(symbol: str) -> dict:
    """
    解析 A 股/港股股票代码
    sh/sz 开头 → A 股
    hk 开头 → 港股
    us 开头 → 美股
    """
    symbol = symbol.lower().strip()
    
    if symbol.startswith('sh') or symbol.startswith('sz'):
        return {'market': 'A', 'sina_symbol': symbol, 'yahoo_symbol': None}
    elif symbol.startswith('hk'):
        # 港股：hk0700 → 0700.HK
        yahoo_sym = symbol[2:].upper() + '.HK'
        return {'market': 'HK', 'sina_symbol': symbol, 'yahoo_symbol': yahoo_sym}
    elif symbol.startswith('us'):
        # 美股：usAAPL → AAPL
        yahoo_sym = symbol[2:].upper()
        return {'market': 'US', 'sina_symbol': None, 'yahoo_symbol': yahoo_sym}
    else:
        # 默认尝试 A 股
        return {'market': 'A', 'sina_symbol': f'sh{symbol}' if len(symbol) == 6 else symbol, 'yahoo_symbol': None}

def fetch_sina(symbol: str) -> dict | None:
    """从新浪财经获取 A 股/港股数据"""
    try:
        url = SOURCES['sina'].format(rn=int(datetime.now().timestamp() * 1000), symbol=symbol)
        req = urllib.request.Request(url, headers={
            'User-Agent': 'Mozilla/5.0 (Windows NT 10.0; Win64; x64) AppleWebKit/537.36',
            'Referer': 'https://finance.sina.com.cn/'
        })
        with urllib.request.urlopen(req, timeout=10) as resp:
            raw = resp.read()
            data = raw.decode('gbk', errors='ignore')
        
        # 解析格式：var hq_str_sh600519="贵州茅台，2050.00,1980.00,..."
        if '=' not in data:
            return None
        
        content = data.split('="')[1].strip('";')
        parts = content.split(',')
        
        if len(parts) < 32:
            return None
        
        name = parts[0]
        current = float(parts[3]) if parts[3] else 0
        open_price = float(parts[1]) if parts[1] else 0
        prev_close = float(parts[2]) if parts[2] else 0
        high = float(parts[4]) if parts[4] else 0
        low = float(parts[5]) if parts[5] else 0
        
        change = current - prev_close
        change_pct = (change / prev_close * 100) if prev_close else 0
        
        return {
            'name': name,
            'current': current,
            'open': open_price,
            'prev_close': prev_close,
            'high': high,
            'low': low,
            'change': change,
            'change_pct': change_pct,
            'source': 'sina'
        }
    except Exception as e:
        return {'error': str(e), 'source': 'sina'}

def fetch_yahoo(symbol: str) -> dict | None:
    """从 Yahoo Finance 获取美股/港股数据"""
    try:
        url = SOURCES['yahoo'].format(symbol=symbol)
        req = urllib.request.Request(url, headers={'User-Agent': 'Mozilla/5.0'})
        with urllib.request.urlopen(req, timeout=10) as resp:
            data = json.loads(resp.read().decode('utf-8'))
        
        result = data['chart']['result'][0]
        meta = result['meta']
        
        current = meta['regularMarketPrice']
        prev_close = meta['previousClose']
        open_price = meta['regularMarketOpen']
        high = meta['regularMarketDayHigh']
        low = meta['regularMarketDayLow']
        
        change = current - prev_close
        change_pct = (change / prev_close * 100) if prev_close else 0
        
        return {
            'name': meta.get('symbol', symbol),
            'current': current,
            'open': open_price,
            'prev_close': prev_close,
            'high': high,
            'low': low,
            'change': change,
            'change_pct': change_pct,
            'source': 'yahoo'
        }
    except Exception as e:
        return {'error': str(e), 'source': 'yahoo'}

def fetch_stock(symbol: str) -> dict:
    """获取单只股票数据"""
    parsed = parse_a_stock(symbol)
    result = {'symbol': symbol.upper(), 'market': parsed['market']}
    
    # 优先使用新浪财经（A 股/港股）
    if parsed['sina_symbol']:
        data = fetch_sina(parsed['sina_symbol'])
        if data and 'error' not in data:
            result.update(data)
            return result
    
    # 备用 Yahoo Finance（美股/港股）
    if parsed['yahoo_symbol']:
        data = fetch_yahoo(parsed['yahoo_symbol'])
        if data and 'error' not in data:
            result.update(data)
            return result
    
    result['error'] = '无法获取数据'
    return result

def format_output(stock: dict) -> str:
    """格式化输出"""
    if 'error' in stock and len(stock) == 2:  # 只有 symbol 和 error
        return f"❌ {stock['symbol']}: {stock['error']}"
    
    symbol = stock['symbol']
    name = stock.get('name', symbol)
    current = stock.get('current', 0)
    change = stock.get('change', 0)
    change_pct = stock.get('change_pct', 0)
    
    # 涨跌颜色标记
    if change >= 0:
        arrow = '📈'
        sign = '+'
    else:
        arrow = '📉'
        sign = ''
    
    return f"{arrow} {symbol} {name}: {current:.2f} ({sign}{change:.2f}, {sign}{change_pct:.2f}%)"

def main():
    if len(sys.argv) < 2:
        print("用法：python fetch_stock.py <股票代码> [股票代码 ...]")
        print("示例：python fetch_stock.py sh600519 sz000001 hk0700 usAAPL")
        sys.exit(1)
    
    symbols = sys.argv[1:]
    results = []
    
    for symbol in symbols:
        data = fetch_stock(symbol)
        results.append(data)
    
    # 输出结果
    print("=" * 60)
    print(f"股票行情 | {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("=" * 60)
    
    for stock in results:
        print(format_output(stock))
    
    print("=" * 60)
    
    # 同时输出 JSON 格式供程序使用
    print("\nJSON:")
    print(json.dumps(results, ensure_ascii=False, indent=2))

if __name__ == '__main__':
    main()
