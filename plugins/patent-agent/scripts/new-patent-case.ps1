param(
  [Parameter(Mandatory = $true)]
  [string]$Title
)

$repoRoot = Split-Path -Parent (Split-Path -Parent (Split-Path -Parent $PSScriptRoot))
$targetDir = Join-Path $repoRoot $Title
$templateDir = Join-Path (Split-Path -Parent $PSScriptRoot) "templates"

if (-not (Test-Path -LiteralPath $targetDir)) {
  New-Item -ItemType Directory -Path $targetDir | Out-Null
}

@(
  "01_intake",
  "02_draft",
  "03_figures",
  "03_figures\generated-diagrams",
  "03_figures\generated-diagrams\mermaid",
  "03_figures\generated-diagrams\plantuml",
  "04_notes"
) | ForEach-Object {
  $path = Join-Path $targetDir $_
  if (-not (Test-Path -LiteralPath $path)) {
    New-Item -ItemType Directory -Path $path -Force | Out-Null
  }
}

Copy-Item -LiteralPath (Join-Path $templateDir "patent-intake-template.md") `
  -Destination (Join-Path $targetDir "01_intake\patent_intake_filled.md") -Force

@'
# 专利案卷

## 专利名称

{0}

## 目录结构

- `01_intake`
  - 存放交底、访谈记录和原始材料
- `02_draft`
  - 存放说明书、权利要求书、摘要等草稿
- `03_figures`
  - 存放附图规划、图源和导出的图片
- `04_notes`
  - 存放审稿意见、风险点和补充说明

## 使用方式

1. 先填写 `01_intake/patent_intake_filled.md`
2. 让 Patent Agent 读取该文件并起草完整专利包
3. 要求输出保存到本案卷目录，而不是只停留在聊天里
4. 如需附图，要求同时生成图源和实际图片文件
'@ -f $Title | Set-Content -LiteralPath (Join-Path $targetDir "README.md") -Encoding UTF8

@'
# {0}

## Usage

1. Fill in `01_intake/patent_intake_filled.md`
2. Ask Patent Agent to draft the patent package into `02_draft`
3. Ask Patent Agent to plan and render the figures into `03_figures`
'@ -f $Title | Set-Content -LiteralPath (Join-Path $targetDir "START_HERE.md") -Encoding UTF8
