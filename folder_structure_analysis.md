# 文件夹结构与功能分析

## 1. 总览

当前工作区根目录已经被清理到只保留三部分：

```text
专利Agent模板案例/
├─ .agents/
├─ plugins/
└─ patent_case_multimodal_dashboard_testing/
```

这三部分分别承担不同职责：

- `.agents`
  - 本地插件市场配置层，用来告诉代理系统“这个工作区里有哪些可用插件”。
- `plugins`
  - Agent 本体层，真正的专利插件代码、技能、脚本、提示词、工作流和依赖都在这里。
- `patent_case_multimodal_dashboard_testing`
  - 当前专利案卷层，属于这一次专利项目的输入、草稿、附图和归档文件，不属于 agent 本体。

从结构上看，这个文件夹已经形成了比较清晰的“平台 + 案卷”两层模式：

1. 平台层负责能力
2. 案卷层负责结果

## 2. 根目录结构说明

### 2.1 `.agents`

结构：

```text
.agents/
└─ plugins/
   └─ marketplace.json
```

功能：

- `marketplace.json`
  - 定义本地插件市场。
  - 当前配置把 `./plugins/patent-agent` 注册为一个可安装/可用的本地插件。
  - 作用是让代理运行时能发现并加载 `patent-agent`。

这个目录本身不是专利内容，也不是业务逻辑，而是“让插件被系统识别”的桥接配置。

### 2.2 `plugins`

这是 agent 的实现层。当前只包含一个插件：

```text
plugins/
└─ patent-agent/
```

### 2.3 `patent_case_multimodal_dashboard_testing`

这是当前专利项目的案卷目录。它不是 agent 框架本身，而是 agent 运行后的项目产出容器。

## 3. `plugins/patent-agent` 结构与功能

### 3.1 目录骨架

```text
plugins/patent-agent/
├─ .codex-plugin/
├─ config/
├─ prompts/
├─ references/
├─ scripts/
├─ skills/
├─ templates/
├─ workflows/
├─ .mcp.json
├─ package.json
├─ package-lock.json
└─ node_modules/
```

可以把它理解成一个“专利写作专用插件”：

- `skills/` 定义做事的方法
- `prompts/` 定义整体角色和行为边界
- `workflows/` 定义完整业务流程
- `scripts/` 负责可执行动作
- `templates/` 提供输入模板
- `references/` 提供辅助说明
- `node_modules/` 提供运行依赖

### 3.2 关键文件与目录

#### `.codex-plugin/plugin.json`

作用：

- 插件元信息入口。
- 声明插件名称、描述、技能目录、MCP 配置入口以及展示信息。
- 相当于这个插件对外的“注册卡片”。

#### `config/patent-agent-profile.json`

作用：

- 定义插件内部的主模式和关键资源映射。
- 当前配置把以下内容串起来：
  - 主模式：`cn-patent-drafting`
  - 输入模板：`templates/patent-intake-template.md`
  - 系统提示词：`prompts/patent-agent-system-prompt.md`
  - 工作流：`workflows/cn-patent-workflow.md`
  - 支持技能：`patent-intake`、`cn-patent-drafting`、`patent-claims-review`、`patent-figure-planning`
  - 项目脚手架：`scripts/new-patent-case.ps1`

它的本质作用是“把插件内部散落的资源组织成一套可用配置”。

#### `prompts/patent-agent-system-prompt.md`

作用：

- 定义 Patent Agent 的总行为约束。
- 重点要求：
  - 输出应符合中国发明专利结构
  - AI/软件类方案要写清楚技术交互关系
  - 不能只写效果，必须写实现手段
  - 当用户要求完整交付时，不能只停留在聊天文本，必须写入文件并核对落盘
  - 附图任务在可渲染时要优先生成真实图片文件

这是整套插件的“总控提示词”。

#### `workflows/cn-patent-workflow.md`

作用：

- 定义中国专利起草流程。

当前流程分为 7 个阶段：

1. Intake Normalization
2. Protection Strategy
3. Specification Drafting
4. Claims Drafting
5. Figure Planning
6. Review and Tightening
7. Case Packaging and Delivery

其中第 7 阶段是后来补进去的，作用非常关键：要求案卷目录、草稿文件、附图文件、README 索引等都真正落盘。

#### `templates/`

包含：

- `patent-intake-template.md`
  - 专利交底模板，用户输入信息的标准格式。
- `patent-mcp.sample.json`
  - MCP 配置示例文件。

作用：

- 保证交底输入格式统一
- 降低后续起草阶段的结构化成本

#### `references/recommended-mcps.md`

作用：

- 记录推荐搭配的 MCP 能力。
- 更偏“辅助说明”，不是执行逻辑。

#### `scripts/`

这是插件的动作层，负责把一些重复、确定性的步骤真正执行出来。

当前主要脚本包括：

- `new-patent-case.ps1`
  - 新建专利案卷目录。
  - 现在会直接创建标准结构：
    - `01_intake`
    - `02_draft`
    - `03_figures`
    - `04_notes`
    - 以及附图输出目录
- `render-case-mermaid-diagrams.mjs`
  - 批量扫描案卷中的 `.mmd` 文件，并渲染出 `PNG/SVG`。
- `run-mermaid-mcp.ps1`
  - 启动 Mermaid MCP 服务。
- `run-plantuml-mcp.ps1`
  - 启动 PlantUML MCP 服务。
- `write-local-mcp-config.ps1`
  - 生成/写入本地 MCP 配置。

这些脚本的意义在于：把“说应该做”变成“真的做出来”。

#### `skills/`

当前技能如下：

- `patent-intake`
  - 将零散交底整理为结构化专利 brief。
- `cn-patent-drafting`
  - 生成中文专利说明书、权利要求书、摘要等草稿。
  - 现在新增了“完成门槛”：不能只停在聊天，必须保存为文件。
- `patent-claims-review`
  - 偏向权利要求审核与收紧。
- `patent-figure-planning`
  - 规划附图、附图编号、图中关系。
  - 现在新增了“必须尽量生成真实图片而不只是 Markdown 图源”的要求。
- `patent-case-finalization`
  - 新增的小 skill。
  - 专门负责案卷归档、README 索引、附图渲染和交付闭环。

从职责上看，skills 已经覆盖了：

1. 输入整理
2. 正文起草
3. 权利要求审核
4. 附图规划
5. 案卷收尾

#### `.mcp.json`

作用：

- 本地 MCP 服务器配置。
- 当前主要用于 Mermaid 和 PlantUML 图形能力接入。

#### `package.json`

作用：

- Node 工程入口。
- 定义了插件依赖和常用命令。

当前重要脚本命令：

- `mcp:write-config`
- `mcp:start:mermaid`
- `mcp:start:plantuml`
- `render:case:mermaid`

依赖主要是：

- `mcp-mermaid`
- `plantuml-mcp-server`

#### `node_modules/`

作用：

- 运行依赖目录。
- 不是业务核心逻辑，也不是专利内容。
- 可以把它理解成插件运行所需的第三方库仓库。

## 4. 当前专利案卷结构与功能

当前案卷目录为：

```text
patent_case_multimodal_dashboard_testing/
├─ 01_intake/
├─ 02_draft/
├─ 03_figures/
├─ 04_notes/
└─ README.md
```

这个目录是“本次专利项目的完整交付容器”。

### 4.1 `README.md`

作用：

- 案卷总索引。
- 集中列出交底、草稿、图源、图片和脚本的入口。
- 用户不需要到处找文件，直接从 README 点进去即可。

### 4.2 `01_intake`

当前内容：

- `patent_intake_filled.md`

作用：

- 保存本专利的交底原始材料。
- 是整个专利起草流程的输入源。

### 4.3 `02_draft`

当前内容：

- `cn_patent_draft_package.md`

作用：

- 保存当前专利的核心草稿包。
- 其中包含：
  - 输入完整性评估
  - 保护策略
  - 说明书草稿
  - 权利要求书
  - 摘要
  - 附图清单与绘制说明
  - 差异分析
  - 风险提示

这是当前案卷里最核心的文本成果。

### 4.4 `03_figures`

这是附图工作区，也是当前案卷里结构最丰富的目录。

当前包含几类文件：

#### A. 附图规划文件

- `figure_plan.md`

作用：

- 说明整个附图体系应该有哪些图、每张图的功能是什么。

#### B. Mermaid 预览稿

例如：

- `fig01_system_block.md`
- `fig02_method_flow.md`
- `fig03_pairing_schematic.md`
- `fig04_knowledge_analysis_flow.md`
- `fig05_result_output.md`

作用：

- 给人看、给 IDE 预览用的说明版图稿。

#### C. Mermaid 源文件

例如：

- `fig01_system_block.mmd`
- `fig02_method_flow.mmd`
- `fig03_pairing_schematic.mmd`
- `fig04_knowledge_analysis_flow.mmd`
- `fig05_result_output.mmd`

作用：

- 机器可渲染的真正图源。
- 后续如果要改图，主要改这里。

#### D. 渲染脚本

- `render_mermaid_diagrams.mjs`

作用：

- 针对当前案卷的 Mermaid 图批量生成图片。
- 属于案卷局部脚本，和插件级的通用脚本互补。

#### E. 图片产物目录

```text
03_figures/generated-diagrams/mermaid/
```

当前已经有 5 张图的 `PNG` 和 `SVG`：

- `fig01_system_block`
- `fig02_method_flow`
- `fig03_pairing_schematic`
- `fig04_knowledge_analysis_flow`
- `fig05_result_output`

作用：

- 真正可交付、可查看、可引用的附图产物。

此外还有：

```text
03_figures/generated-diagrams/plantuml/
```

作用：

- 预留给 PlantUML 产物。
- 当前主要还是 Mermaid 输出为主。

### 4.5 `04_notes`

作用：

- 预留给审稿意见、补充说明、风险点和复核记录。
- 目前这个目录还是空的，说明当前案卷主要完成了输入、正文和附图，还没有额外沉淀更多审稿记录。

## 5. 这套结构的工作方式

从使用流程上，这个工作区大致按下面的逻辑运行：

1. `.agents/plugins/marketplace.json`
   - 让系统识别 `patent-agent` 插件
2. `plugins/patent-agent`
   - 提供专利处理能力
3. `new-patent-case.ps1`
   - 建立案卷目录
4. `01_intake/patent_intake_filled.md`
   - 填写交底
5. `cn-patent-drafting`
   - 输出草稿到 `02_draft`
6. `patent-figure-planning`
   - 规划附图并生成图源到 `03_figures`
7. `render-case-mermaid-diagrams.mjs`
   - 生成真实图片到 `generated-diagrams`
8. `patent-case-finalization`
   - 更新 README、检查落盘、完成案卷归档

也就是说，这不是单纯的“模板文件夹”，而是一套已经具备基本闭环能力的专利案卷工作区。

## 6. 哪些属于 agent 本身，哪些属于项目结果

### 属于 agent 本身

- `.agents`
- `plugins/patent-agent`

这些文件定义的是能力、规则、技能、脚本和运行依赖。

### 属于当前项目结果

- `patent_case_multimodal_dashboard_testing`

这是具体某一项专利的案卷，不是通用能力，而是一次运行成果的归档目录。

## 7. 当前结构的优点

- 平台层和项目层已经分离，不容易混淆。
- 输入、正文、附图、备注分区清晰。
- 既保留图源，也保留真实图片，后续修改和交付都方便。
- 新增了 `patent-case-finalization` 以后，完整交付的闭环更明确。
- README 作为案卷总索引，降低了查找成本。

## 8. 当前结构的可改进点

- `04_notes` 目前为空，后续可以沉淀：
  - 审稿意见
  - 缺失信息清单
  - 现有技术检索待办
  - 权利要求收紧记录
- 当前案卷里同时保留了案卷级 `render_mermaid_diagrams.mjs` 与插件级通用渲染脚本，后续可以统一策略：
  - 要么只保留插件级通用脚本
  - 要么明确“案卷级脚本用于冻结当时版本”
- 若后续专利项目增多，可以考虑在根目录再增加一个统一的 `cases/` 目录，把多个案卷收在一起。

## 9. 结论

这个文件夹已经不再是单纯的“模板示例”，而是一个专利 agent 工作区，包含两层核心内容：

1. `plugins/patent-agent`
   - 负责专利起草能力、附图能力、归档能力
2. `patent_case_multimodal_dashboard_testing`
   - 负责当前具体专利项目的输入、草稿、附图和归档结果

如果从工程角度总结，这套结构的本质是：

- 用插件目录沉淀通用能力
- 用案卷目录沉淀单项目成果
- 用脚本把“写出来”升级为“真正落盘并可交付”
