param()

$pluginRoot = Split-Path -Parent $PSScriptRoot
$diagramRoot = Join-Path (Split-Path -Parent (Split-Path -Parent $pluginRoot)) "generated-diagrams"
$mermaidRoot = Join-Path $diagramRoot "mermaid"

if (-not (Test-Path -LiteralPath $mermaidRoot)) {
  New-Item -ItemType Directory -Path $mermaidRoot -Force | Out-Null
}

Set-Location -LiteralPath $mermaidRoot
node (Join-Path $pluginRoot "node_modules\\mcp-mermaid\\build\\index.js") --transport stdio
