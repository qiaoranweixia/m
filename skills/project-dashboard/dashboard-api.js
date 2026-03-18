#!/usr/bin/env node
/**
 * 📊 项目管理面板 API 端点
 * 为 OpenClaw 控制 UI 提供面板数据
 */

const fs = require('fs');
const path = require('path');

const WORKSPACE = process.env.OPENCLAW_WORKSPACE || path.join(process.env.HOME, 'openclaw-workspace');
const DASHBOARD_FILE = path.join(WORKSPACE, 'PROJECT-DASHBOARD.md');
const RECORDS_DIR = path.join(WORKSPACE, 'records');

/**
 * 解析 Markdown 表格
 */
function parseTable(lines) {
  if (lines.length < 3) return [];
  
  const headers = lines[0].split('|').filter(h => h.trim()).map(h => h.trim());
  const rows = [];
  
  for (let i = 2; i < lines.length; i++) {
    const line = lines[i].trim();
    if (line && line.startsWith('|') && !line.includes('---')) {
      const cells = line.split('|').filter(c => c.trim()).map(c => c.trim());
      if (cells.length === headers.length) {
        const row = {};
        headers.forEach((h, idx) => {
          row[h] = cells[idx];
        });
        rows.push(row);
      }
    }
  }
  
  return rows;
}

/**
 * 解析面板 Markdown 文件
 */
function parseDashboard(markdown) {
  const result = {
    lastUpdate: null,
    projects: [],
    decisions: [],
    stats: {},
    notifications: []
  };
  
  const lines = markdown.split('\n');
  let currentSection = null;
  let tableLines = [];
  
  for (const line of lines) {
    // 提取最后更新时间
    if (line.includes('最后更新')) {
      const match = line.match(/\*\*最后更新\*\*: (.+)/);
      if (match) result.lastUpdate = match[1].trim();
    }
    
    // 检测新章节
    if (line.startsWith('## ')) {
      // 处理之前的表格
      if (tableLines.length > 0 && currentSection) {
        const table = parseTable(tableLines);
        if (currentSection.includes('进行项目')) {
          result.projects = table;
        } else if (currentSection.includes('待决策')) {
          result.decisions = table;
        }
        tableLines = [];
      }
      currentSection = line.replace('## ', '').trim();
    } else if (line.startsWith('|') && currentSection) {
      tableLines.push(line);
    }
    
    // 提取统计
    if (line.includes('| 进行中项目 |')) {
      const match = line.match(/\| 进行中项目 \| (\d+)/);
      if (match) result.stats.inProgress = parseInt(match[1]);
    }
    if (line.includes('| 待决策事项 |')) {
      const match = line.match(/\| 待决策事项 \| (\d+)/);
      if (match) result.stats.pendingDecisions = parseInt(match[1]);
    }
  }
  
  // 处理最后一个表格
  if (tableLines.length > 0 && currentSection) {
    const table = parseTable(tableLines);
    if (currentSection.includes('进行项目')) {
      result.projects = table;
    } else if (currentSection.includes('待决策')) {
      result.decisions = table;
    }
  }
  
  return result;
}

/**
 * 获取面板数据
 */
function getDashboard() {
  try {
    if (!fs.existsSync(DASHBOARD_FILE)) {
      return {
        error: 'Dashboard not found',
        message: 'Please run update-dashboard.sh first'
      };
    }
    
    const markdown = fs.readFileSync(DASHBOARD_FILE, 'utf8');
    return parseDashboard(markdown);
  } catch (err) {
    return {
      error: 'Failed to read dashboard',
      message: err.message
    };
  }
}

/**
 * 扫描记录目录获取最新状态
 */
function scanRecords() {
  try {
    if (!fs.existsSync(RECORDS_DIR)) {
      return { projects: [], decisions: [] };
    }
    
    const files = fs.readdirSync(RECORDS_DIR);
    const projects = [];
    const decisions = [];
    
    for (const file of files) {
      if (file.startsWith('需求-') && file.endsWith('.md')) {
        const content = fs.readFileSync(path.join(RECORDS_DIR, file), 'utf8');
        const statusMatch = content.match(/状态：(待确认 | 已确认 | 已变更)/);
        projects.push({
          id: file.match(/需求-(\d+-\d+)/)?.[1] || 'unknown',
          file: file,
          status: statusMatch?.[1] || 'unknown'
        });
      } else if (file.startsWith('决策-') && file.endsWith('.md')) {
        const content = fs.readFileSync(path.join(RECORDS_DIR, file), 'utf8');
        const statusMatch = content.match(/状态：(待处理 | 待确认 | 已完成)/);
        if (statusMatch?.[1] === '待处理' || statusMatch?.[1] === '待确认') {
          decisions.push({
            id: file.match(/决策-(\d+-\d+)/)?.[1] || 'unknown',
            file: file,
            status: statusMatch?.[1] || 'unknown'
          });
        }
      }
    }
    
    return { projects, decisions };
  } catch (err) {
    return { error: err.message };
  }
}

// 命令行调用
if (require.main === module) {
  const action = process.argv[2] || 'get';
  
  if (action === 'get') {
    console.log(JSON.stringify(getDashboard(), null, 2));
  } else if (action === 'scan') {
    console.log(JSON.stringify(scanRecords(), null, 2));
  } else {
    console.log('Usage: dashboard-api.js [get|scan]');
    process.exit(1);
  }
}

module.exports = { getDashboard, scanRecords };
