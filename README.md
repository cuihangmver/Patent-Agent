# Patent Agent 使用说明书

## 1. 文档目的

本说明书用于指导用户在当前工作区中使用 Patent Agent 完成专利交底整理、专利文稿起草、附图生成和案卷归档。

当前工作区已经包含：

- 专利 agent 插件本体
- 专利交底网页填写页
- 交底 Markdown 文件
- 当前专利案卷目录

其中，新增的 [专利交底填写页.html](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/专利交底填写页.html>) 用于生成 [patent_intake_filled.md](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_intake_filled.md>)，该 Markdown 文件作为专利交底说明书输入给 agent 使用。

## 2. 整体使用流程

建议按以下顺序使用：

1. 打开 [专利交底填写页.html](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/专利交底填写页.html>)
2. 在页面中填写专利交底信息
3. 生成或保存 [patent_intake_filled.md](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_intake_filled.md>)
4. 让 Patent Agent 读取该交底文件
5. 让 Patent Agent 输出专利草稿包
6. 如需附图，让 Patent Agent 生成图源和实际图片
7. 将结果整理到案卷目录中，便于后续审稿和交付

## 3. 关键文件说明

### 3.1 交底填写页

- 文件：[专利交底填写页.html](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/专利交底填写页.html>)
- 作用：
  - 提供可视化表单页面
  - 用于录入专利标题、背景、创新点、技术方案、实施例、附图需求等内容
  - 自动生成标准格式的 `patent_intake_filled.md`

适用场景：

- 不想直接手写 Markdown
- 希望按字段逐项填写专利交底
- 希望减少格式错误

### 3.2 交底说明书

- 文件：[patent_intake_filled.md](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_intake_filled.md>)
- 作用：
  - 作为专利交底说明书
  - 作为 agent 起草说明书、权利要求书和摘要的主要输入

建议：

- 至少填写以下核心信息：
  - 专利标题
  - 技术背景
  - 现有技术缺陷
  - 核心创新点
  - 整体技术方案
  - 实施场景

### 3.3 当前专利案卷目录

- 目录：[patent_case_multimodal_dashboard_testing](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing>)
- 作用：
  - 保存当前专利项目的完整材料
  - 包括输入、草稿、附图和索引

案卷目录结构如下：

- `01_intake`
  - 保存交底文件副本
- `02_draft`
  - 保存专利草稿包
- `03_figures`
  - 保存附图规划、Mermaid 图源、预览文件和输出图片
- `04_notes`
  - 预留给审稿意见和补充记录

## 4. 如何使用交底填写页

### 4.1 打开页面

直接在本地浏览器中打开：

- [专利交底填写页.html](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/专利交底填写页.html>)

### 4.2 填写内容

页面中应重点填写以下部分：

- 基本信息
  - 专利标题
  - 专利类型
  - 目标法域
  - 保护客体
- 技术背景
  - 所属技术领域
  - 应用场景
  - 现有技术方案
  - 现有缺陷
- 核心创新
  - 核心创新点 1/2/3
  - 与现有方案最大差异
  - 最想保护的点
- 技术方案
  - 整体思路
  - 系统模块
  - 核心流程
  - 输入输出
- 实施例
- 附图需求
- 输出要求

### 4.3 生成交底 Markdown

填写完成后，页面会生成标准的 `patent_intake_filled.md` 内容。

保存逻辑通常为：

- 优先直接写回本地 `patent_intake_filled.md`
- 如果浏览器不支持直接写回，则下载同名 Markdown 文件

使用要求：

- 保存后确认根目录中已存在或更新 [patent_intake_filled.md](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_intake_filled.md>)
- 如后续要归档到某个案卷，可再复制或同步到该案卷的 `01_intake` 目录

## 5. 如何让 agent 起草专利

当 `patent_intake_filled.md` 准备好后，可以直接让 agent 读取这份文件并起草。

推荐提法：

- “按 `patent_intake_filled.md` 中的内容进行编写”
- “读取交底文件，输出完整专利草稿包”
- “请把说明书、权利要求书、摘要和附图规划都写出来”
- “请将输出保存到案卷目录”

正常情况下，agent 会按以下逻辑工作：

1. 读取交底文件
2. 判断信息完整性
3. 给出保护策略
4. 起草说明书
5. 起草权利要求书
6. 起草摘要
7. 输出附图规划
8. 将结果保存到案卷目录

## 6. 如何生成附图

如果专利需要附图，可以继续要求 agent 处理附图部分。

推荐提法：

- “把图都补齐”
- “生成附图源文件和实际图片”
- “把附图整理到案卷目录”

当前工作区支持两层附图输出：

### 6.1 图源文件

位置示例：

- [03_figures/fig01_system_block.mmd](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing/03_figures/fig01_system_block.mmd>)
- [03_figures/fig02_method_flow.mmd](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing/03_figures/fig02_method_flow.mmd>)

作用：

- 用于保存 Mermaid 图源
- 后续可修改再重新渲染

### 6.2 实际图片文件

位置示例：

- [03_figures/generated-diagrams/mermaid](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing/03_figures/generated-diagrams/mermaid>)

当前可输出：

- `PNG`
- `SVG`

这部分才是真正可查看、可交付的附图文件。

## 7. 推荐的完整操作方式

对于一项新专利，推荐按下面方式使用：

### 第一步：填写交底

打开 [专利交底填写页.html](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/专利交底填写页.html>)，填写并生成 [patent_intake_filled.md](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_intake_filled.md>)。

### 第二步：让 agent 起草正文

让 agent 读取交底文件并生成：

- 说明书
- 权利要求书
- 摘要
- 附图规划

### 第三步：整理进案卷

让 agent 将结果保存到：

- [patent_case_multimodal_dashboard_testing/01_intake](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing/01_intake>)
- [patent_case_multimodal_dashboard_testing/02_draft](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing/02_draft>)
- [patent_case_multimodal_dashboard_testing/03_figures](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing/03_figures>)

### 第四步：生成附图

让 agent 继续生成：

- 图源文件
- PNG/SVG 图片文件

### 第五步：检查 README 索引

查看：

- [patent_case_multimodal_dashboard_testing/README.md](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_case_multimodal_dashboard_testing/README.md>)

确认交底、草稿、附图和图片链接都已经可用。

## 8. 常用指令一句话版

以下指令都可以直接整句发给 agent 使用。

### 8.1 一句直接生成完整专利包

```text
请读取 patent_intake_filled.md，并基于其中内容直接生成完整专利包，包括说明书、权利要求书、摘要、附图规划、附图源文件和实际 PNG/SVG 图片，并将全部结果整理保存到专利案卷文件夹中。
```

### 8.2 一句要求补齐并归档附图

```text
请把当前专利的附图全部补齐，生成图源文件和实际 PNG/SVG 图片，并统一整理到案卷目录的 03_figures 中。
```

### 8.3 一句要求生成案卷索引说明

```text
请为当前专利案卷生成一份 README 或使用说明，写清交底、草稿、附图和图片文件的入口与用途。
```

## 9. 使用注意事项

- `专利交底填写页.html` 用于生成交底输入，不直接等同于最终专利说明书。
- 真正作为起草输入的是 `patent_intake_filled.md`。
- 如果网页填写后没有成功写回本地文件，需要手动确认下载的 Markdown 是否已经替换到正确位置。
- 如果要求附图，建议明确提出“生成真实图片文件”，避免只得到图源或 Markdown 代码。
- 如果要求完整交付，建议明确提出“保存到案卷目录”，避免结果只停留在聊天中。

## 10. 结论

这套 Patent Agent 的推荐使用方式可以概括为：

1. 用 [专利交底填写页.html](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/专利交底填写页.html>) 录入交底
2. 生成 [patent_intake_filled.md](</c:/Users/DELL/Desktop/专利agent/专利Agent模板案例/patent_intake_filled.md>) 作为交底说明书
3. 让 agent 基于该交底文件起草专利
4. 让 agent 输出并归档说明书、权利要求书、摘要和附图
5. 将所有结果沉淀到案卷目录中，便于继续修改、审稿和交付

如果后续还要新增专利项目，建议继续沿用“交底页 -> Markdown 交底 -> agent 起草 -> 案卷归档”的模式。
