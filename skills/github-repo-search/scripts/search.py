#!/usr/bin/env python3
"""
GitHub 仓库搜索脚本
使用 GitHub API 搜索仓库、用户、代码

用法:
    python search.py <搜索关键词> [选项]
    
选项:
    --topic <topic>     按主题筛选
    --language <lang>   按编程语言筛选
    --stars <n>         最小 star 数
    --forks <n>         最小 fork 数
    --limit <n>         结果数量 (默认 10, 最大 100)
    --sort <field>      排序字段 (stars/forks/updated, 默认 stars)
    --order <asc|desc>  排序顺序 (默认 desc)

示例:
    python search.py "machine learning" --language Python --stars 1000
    python search.py "react ui" --topic component --limit 20
    python search.py "awesome" --sort stars --limit 5
"""

import sys
import json
import urllib.request
import urllib.parse
import os
from datetime import datetime

# GitHub API 配置
API_BASE = "https://api.github.com"
TOKEN = os.environ.get("GITHUB_TOKEN", "")  # 可选，有 token 可提高限流

def search_repos(query: str, **filters) -> list:
    """搜索 GitHub 仓库"""
    
    # 构建搜索查询
    search_parts = [query]
    
    # 添加过滤器
    if filters.get('language'):
        search_parts.append(f"language:{filters['language']}")
    if filters.get('topic'):
        search_parts.append(f"topic:{filters['topic']}")
    if filters.get('min_stars'):
        search_parts.append(f"stars:>={filters['min_stars']}")
    if filters.get('min_forks'):
        search_parts.append(f"forks:>={filters['min_forks']}")
    if filters.get('user'):
        search_parts.append(f"user:{filters['user']}")
    if filters.get('org'):
        search_parts.append(f"org:{filters['org']}")
    
    search_query = " ".join(search_parts)
    
    # 构建 API URL
    params = {
        'q': search_query,
        'sort': filters.get('sort', 'stars'),
        'order': filters.get('order', 'desc'),
        'per_page': min(filters.get('limit', 10), 100)
    }
    
    url = f"{API_BASE}/search/repositories?{urllib.parse.urlencode(params)}"
    
    # 发送请求
    headers = {
        'Accept': 'application/vnd.github.v3+json',
        'User-Agent': 'OpenClaw-Stock-Monitor'
    }
    
    if TOKEN:
        headers['Authorization'] = f'token {TOKEN}'
    
    try:
        req = urllib.request.Request(url, headers=headers)
        with urllib.request.urlopen(req, timeout=30) as resp:
            data = json.loads(resp.read().decode('utf-8'))
            return data.get('items', [])
    except urllib.error.HTTPError as e:
        if e.code == 403:
            return [{'error': 'API 限流，请稍后重试或设置 GITHUB_TOKEN'}]
        return [{'error': f'HTTP {e.code}: {e.reason}'}]
    except Exception as e:
        return [{'error': str(e)}]

def format_repo(repo: dict) -> str:
    """格式化仓库信息"""
    if 'error' in repo:
        return f"❌ {repo['error']}"
    
    name = repo.get('full_name', 'Unknown')
    description = repo.get('description', '无描述') or '无描述'
    stars = repo.get('stargazers_count', 0)
    forks = repo.get('forks_count', 0)
    language = repo.get('language', 'Unknown')
    url = repo.get('html_url', '')
    updated = repo.get('updated_at', '')
    
    # 格式化更新时间
    if updated:
        updated_dt = datetime.fromisoformat(updated.replace('Z', '+00:00'))
        updated_str = updated_dt.strftime('%Y-%m-%d')
    else:
        updated_str = 'Unknown'
    
    # 截断描述
    if len(description) > 80:
        description = description[:77] + '...'
    
    return {
        'name': name,
        'description': description,
        'stars': stars,
        'forks': forks,
        'language': language or 'Unknown',
        'url': url,
        'updated': updated_str
    }

def output_text(results: list):
    """文本格式输出"""
    print("=" * 80)
    print(f"GitHub 仓库搜索 | {datetime.now().strftime('%Y-%m-%d %H:%M:%S')}")
    print("=" * 80)
    
    for i, repo in enumerate(results, 1):
        if 'error' in repo:
            print(f"❌ {repo['error']}")
            continue
        
        print(f"\n{i}. {repo['name']} ⭐ {repo['stars']:,} | 🔱 {repo['forks']:,}")
        print(f"   📝 {repo['description']}")
        print(f"   💻 {repo['language']} | 📅 更新：{repo['updated']}")
        print(f"   🔗 {repo['url']}")
    
    print("\n" + "=" * 80)
    print(f"共找到 {len(results)} 个结果")

def output_json(results: list):
    """JSON 格式输出"""
    print(json.dumps(results, ensure_ascii=False, indent=2))

def main():
    if len(sys.argv) < 2:
        print(__doc__)
        sys.exit(1)
    
    # 解析参数
    args = sys.argv[1:]
    query_parts = []
    filters = {}
    
    i = 0
    while i < len(args):
        arg = args[i]
        if arg == '--language' and i + 1 < len(args):
            filters['language'] = args[i + 1]
            i += 2
        elif arg == '--topic' and i + 1 < len(args):
            filters['topic'] = args[i + 1]
            i += 2
        elif arg == '--stars' and i + 1 < len(args):
            filters['min_stars'] = int(args[i + 1])
            i += 2
        elif arg == '--forks' and i + 1 < len(args):
            filters['min_forks'] = int(args[i + 1])
            i += 2
        elif arg == '--limit' and i + 1 < len(args):
            filters['limit'] = int(args[i + 1])
            i += 2
        elif arg == '--sort' and i + 1 < len(args):
            filters['sort'] = args[i + 1]
            i += 2
        elif arg == '--order' and i + 1 < len(args):
            filters['order'] = args[i + 1]
            i += 2
        elif arg == '--user' and i + 1 < len(args):
            filters['user'] = args[i + 1]
            i += 2
        elif arg == '--org' and i + 1 < len(args):
            filters['org'] = args[i + 1]
            i += 2
        elif arg == '--json':
            filters['json_output'] = True
            i += 1
        else:
            query_parts.append(arg)
            i += 1
    
    query = " ".join(query_parts)
    
    if not query:
        print("错误：请提供搜索关键词")
        sys.exit(1)
    
    # 执行搜索
    repos = search_repos(query, **filters)
    
    # 格式化结果
    results = [format_repo(repo) for repo in repos]
    
    # 输出
    if filters.get('json_output'):
        output_json(results)
    else:
        output_text(results)

if __name__ == '__main__':
    main()
