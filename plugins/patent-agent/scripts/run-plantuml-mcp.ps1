param()

$pluginRoot = Split-Path -Parent $PSScriptRoot
$diagramRoot = Join-Path (Split-Path -Parent (Split-Path -Parent $pluginRoot)) "generated-diagrams"
$plantumlRoot = Join-Path $diagramRoot "plantuml"

if (-not (Test-Path -LiteralPath $plantumlRoot)) {
  New-Item -ItemType Directory -Path $plantumlRoot -Force | Out-Null
}

$env:PLANTUML_SERVER_URL = "https://www.plantuml.com/plantuml"
$env:PLANTUML_ALLOWED_DIRS = $plantumlRoot

Set-Location -LiteralPath $plantumlRoot
node (Join-Path $pluginRoot "node_modules\\plantuml-mcp-server\\dist\\plantuml-mcp-server.js")
