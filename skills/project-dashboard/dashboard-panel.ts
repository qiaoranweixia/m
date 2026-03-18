/**
 * 📊 项目管理面板组件
 * 在 OpenClaw 控制 UI 中显示项目进度和待决策事项
 */

import { LitElement, html, css } from 'lit';
import { customElement, state } from 'lit/decorators.js';

@customElement('project-dashboard-panel')
export class ProjectDashboardPanel extends LitElement {
  @state() private dashboard: any = null;
  @state() private loading = false;
  @state() private lastUpdate: Date | null = null;

  async fetchDashboard() {
    this.loading = true;
    try {
      const response = await fetch('/__openclaw__/workspace/PROJECT-DASHBOARD.md');
      const text = await response.text();
      this.dashboard = this.parseMarkdown(text);
      this.lastUpdate = new Date();
    } catch (err) {
      console.error('Failed to fetch dashboard:', err);
    } finally {
      this.loading = false;
    }
  }

  private parseMarkdown(markdown: string): any {
    // 简化的 Markdown 解析器
    const sections: any = {};
    const lines = markdown.split('\n');
    let currentSection = '';
    
    for (const line of lines) {
      if (line.startsWith('## ')) {
        currentSection = line.replace('## ', '').trim();
        sections[currentSection] = [];
      } else if (line.startsWith('|') && currentSection) {
        sections[currentSection].push(line);
      }
    }
    
    return sections;
  }

  async firstUpdated() {
    await this.fetchDashboard();
    // 每小时自动刷新
    setInterval(() => this.fetchDashboard(), 3600000);
  }

  render() {
    return html`
      <div class="dashboard">
        <header class="header">
          <h1>📊 项目管理面板</h1>
          <div class="header-actions">
            <button @click=${() => this.fetchDashboard()} ?disabled=${this.loading}>
              ${this.loading ? '刷新中...' : '🔄 刷新'}
            </button>
          </div>
        </header>

        ${this.lastUpdate
          ? html`<div class="last-update">最后更新：${this.lastUpdate.toLocaleTimeString()}</div>`
          : ''}

        <div class="content">
          ${this.renderProjectsSection()} ${this.renderDecisionsSection()} ${this.renderStatsSection()}
        </div>
      </div>
    `;
  }

  private renderProjectsSection() {
    return html`
      <section class="section">
        <h2>🚦 当前进行项目</h2>
        <div class="table-wrapper">
          <table class="data-table">
            <thead>
              <tr>
                <th>项目编号</th>
                <th>项目名称</th>
                <th>当前阶段</th>
                <th>状态</th>
                <th>等待决策</th>
                <th>下一步</th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td colspan="6" class="empty-state">暂无进行中项目</td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    `;
  }

  private renderDecisionsSection() {
    return html`
      <section class="section">
        <h2>⏰ 待决策事项</h2>
        <div class="table-wrapper">
          <table class="data-table">
            <thead>
              <tr>
                <th>优先级</th>
                <th>项目</th>
                <th>决策内容</th>
                <th>截止时间</th>
                <th>状态</th>
              </tr>
            </thead>
            <tbody>
              <tr>
                <td colspan="5" class="empty-state">暂无待决策事项</td>
              </tr>
            </tbody>
          </table>
        </div>
      </section>
    `;
  }

  private renderStatsSection() {
    return html`
      <section class="section">
        <h2>📈 项目统计</h2>
        <div class="stats-grid">
          <div class="stat-card">
            <div class="stat-value">0</div>
            <div class="stat-label">进行中项目</div>
          </div>
          <div class="stat-card">
            <div class="stat-value">0</div>
            <div class="stat-label">待决策事项</div>
          </div>
          <div class="stat-card">
            <div class="stat-value">1</div>
            <div class="stat-label">今日更新</div>
          </div>
        </div>
      </section>
    `;
  }

  static styles = css`
    .dashboard {
      padding: 20px;
      max-width: 1400px;
      margin: 0 auto;
    }

    .header {
      display: flex;
      justify-content: space-between;
      align-items: center;
      margin-bottom: 20px;
    }

    .header h1 {
      margin: 0;
      font-size: 24px;
    }

    .header-actions button {
      padding: 8px 16px;
      background: var(--oc-primary, #007bff);
      color: white;
      border: none;
      border-radius: 4px;
      cursor: pointer;
    }

    .header-actions button:disabled {
      opacity: 0.6;
      cursor: not-allowed;
    }

    .last-update {
      font-size: 12px;
      color: var(--oc-text-muted, #666);
      margin-bottom: 20px;
    }

    .section {
      margin-bottom: 30px;
    }

    .section h2 {
      font-size: 18px;
      margin-bottom: 15px;
      color: var(--oc-text, #333);
    }

    .table-wrapper {
      overflow-x: auto;
    }

    .data-table {
      width: 100%;
      border-collapse: collapse;
      background: var(--oc-bg-card, white);
      border-radius: 8px;
      overflow: hidden;
    }

    .data-table th,
    .data-table td {
      padding: 12px;
      text-align: left;
      border-bottom: 1px solid var(--oc-border, #e0e0e0);
    }

    .data-table th {
      background: var(--oc-bg-header, #f5f5f5);
      font-weight: 600;
    }

    .empty-state {
      text-align: center;
      color: var(--oc-text-muted, #999);
      padding: 40px !important;
    }

    .stats-grid {
      display: grid;
      grid-template-columns: repeat(auto-fit, minmax(200px, 1fr));
      gap: 20px;
    }

    .stat-card {
      background: var(--oc-bg-card, white);
      padding: 20px;
      border-radius: 8px;
      text-align: center;
      box-shadow: 0 2px 4px rgba(0, 0, 0, 0.1);
    }

    .stat-value {
      font-size: 36px;
      font-weight: bold;
      color: var(--oc-primary, #007bff);
    }

    .stat-label {
      margin-top: 8px;
      color: var(--oc-text-muted, #666);
    }
  `;
}
