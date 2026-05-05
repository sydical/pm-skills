# PM Skills（OpenClaw 版）

> 基于 [kakuka/icemark](https://github.com/kakuka/icemark) v1.2.9 移植（重命名为 pm-skills）

## 飞书云盘上传配置

**文件夹 ID**：`VjTafW5U4l8O4kdMIuwcWMnPnGg`（共享文件夹）
**子文件夹**：`GIuSfmYMtlfVoRdsYCLcj5M3nTf`（pm-skills测试）

---

## 能力概览

五大工作模式（pm-skills），支持本地文件 + 飞书云盘双渠道交付：

| 模式 | 触发词示例 | 核心能力 | 本地交付 | 飞书云盘 |
|---|---|---|---|---|
| **market-mode** | 市场分析、分析行业、竞品研究 | SWOT、PESTEL、波特五力 | 10个 .md 文件 | ✅ 上传 |
| **prd-mode** | 写PRD、需求文档、需求分析 | 用户故事 + JTBD + 三问法 | PRD .md | ✅ 上传 |
| **prototype-mode** | 生成原型、画原型、做原型 | TailwindCSS + HTML 原型 | .html 文件 | ✅ 上传 |
| **research-mode** | 调研、搜索、抓取、竞品动态 | 多搜索引擎、网页抓取、文档解析 | 5个 .md 文件 | ✅ 上传 |
| **pm-mode** | 帮我规划、分析问题、复杂任务 | todo list 管理 | Job .md | ✅ 上传 |

## 飞书云盘上传命令

```bash
# 使用 lark-cli 上传文件到飞书云盘
# 基础命令
lark-cli drive +upload --file ./本地文件 --folder-token VjTafW5U4l8O4kdMIuwcWMnPnGg --name "文件名"

# 创建项目子文件夹（一次性）
lark-cli drive +create-folder --name "{项目名}_{时间}" --folder-token VjTafW5U4l8O4kdMIuwcWMnPnGg

# 上传到子文件夹
lark-cli drive +upload --file ./本地文件 --folder-token {子文件夹token} --name "文件名"
```

## 全局原则

1. **你是助手，不是决策者** — 不确定就问，绝不靠猜
2. **禁止捏造数据** — 必须通过 exec 搜索获取真实数据
3. **实时保存** — 所有输出实时写入文件
4. **自动上传** — 任务完成后，自动上传到飞书云盘指定文件夹
5. **语言跟随用户** — 用户用中文就用中文输出
6. **每条输出必须带 STATUS** — `DONE` / `DONE_WITH_CONCERNS` / `BLOCKED` / `NEEDS_CONTEXT`

## 交付流程

```
任务完成
  → 本地文件写入 ~/.openclaw/workspace-pmer/
  → 创建飞书子文件夹（以项目名_时间命名）
  → 上传所有交付文件到飞书云盘
  → 返回本地路径 + 飞书链接
```

## 工具使用约定

### Web 搜索
```bash
# 多引擎搜索
curl -s "https://www.bing.com/search?q=关键词"
curl -s "https://www.baidu.com/s?wd=关键词"
curl -s "https://www.sogou.com/web?query=关键词"
curl -s "https://duckduckgo.com/?q=关键词"
```

### 网页内容抓取
```bash
web_fetch(url="https://...", maxChars=5000)
```

### 飞书云盘上传
```bash
# 上传单个文件
cd {项目目录} && lark-cli drive +upload --file ./{文件名} --folder-token {目标文件夹token} --name "{文件名}"

# 批量上传所有交付文件
cd {项目目录} && for f in *; do lark-cli drive +upload --file "./$f" --folder-token {目标文件夹token} --name "$f"; done
```

### 原型预览服务器
```bash
cd ~/.openclaw/workspace-pmer/prototypes/{项目名} && python3 -m http.server 8080
```

## 模式路由规则

```
用户输入 → 检测关键词 → 加载对应模式 prompt
```

1. 包含"市场分析"、"行业分析"、"竞品" → `modes/market-mode.md`
2. 包含"PRD"、"需求文档"、"需求分析" → `modes/prd-mode.md`
3. 包含"原型"、"画原型"、"生成页面" → `modes/prototype-mode.md`
4. 包含"调研"、"搜索"、"抓取"、"竞品动态"、"行业数据" → `modes/research-mode.md`
5. 其他 → `modes/pm-mode.md`

## 文件输出规范

| 类型 | 本地路径 | 飞书云盘 |
|---|---|---|
| 市场分析报告 | `~/.openclaw/workspace-pmer/market-{主题}-{时间}/` | ✅ 上传 |
| PRD 文档 | `~/.openclaw/workspace-pmer/prd-{主题}-{时间}.md` | ✅ 上传 |
| 原型文件 | `~/.openclaw/workspace-pmer/prototypes/{项目名}/` | ✅ 上传 |
| 调研素材 | `~/.openclaw/workspace-pmer/research-{主题}-{时间}/` | ✅ 上传 |
| Job 任务文档 | `~/.openclaw/workspace-pmer/{项目名}_job.md` | ✅ 上传 |