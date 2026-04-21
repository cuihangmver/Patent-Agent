# Recommended MCPs For Patent Agent

本插件当前已经在本地安装并可配置两类图形相关 MCP：

1. `mermaid`
2. `plantuml`

对应配置文件位于 `../.mcp.json`，可通过 `../scripts/write-local-mcp-config.ps1` 重生成。

下面给出推荐接入的 MCP 类型和用途，实际启用时可参考 `../templates/patent-mcp.sample.json`。

## 1. CNIPA / Patent Search MCP

用途：
- 检索中国专利公开文本
- 对比现有技术
- 辅助撰写背景技术和差异点

建议能力：
- 关键词检索
- 公开号/申请号查询
- 摘要与权利要求抽取
- 同族/引用关系查询

## 2. Scholar / Literature Search MCP

用途：
- 检索论文、标准、技术方案公开资料
- 用于技术背景补强和现有技术归纳

建议能力：
- 标题/关键词搜索
- 摘要抓取
- 发表年份与来源信息返回

## 3. DOCX Export MCP

用途：
- 将最终 Markdown 草稿导出为 Word 文档
- 统一页眉页脚、标题样式和编号格式

建议能力：
- Markdown 转 DOCX
- 模板套版
- 批量导出

## 4. Diagram Export MCP

用途：
- 将流程图、框图、时序图从结构化描述转换为 SVG/PNG
- 降低手工绘图成本

建议能力：
- Mermaid / PlantUML / Graphviz 渲染
- SVG 导出
- 图号、图名统一处理

## 5. Local Knowledge Base MCP

用途：
- 复用你历史写过的专利结构和领域术语
- 形成企业内部专利知识库

建议能力：
- 按标题/关键词检索历史案例
- 检索标准写法、模块命名、权利要求句式
- 支持本地文件夹索引

## 推荐接入优先级

1. Mermaid MCP
2. PlantUML MCP
3. CNIPA / Patent Search MCP
4. DOCX Export MCP
5. Local Knowledge Base MCP
6. Scholar / Literature Search MCP
