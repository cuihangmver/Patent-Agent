param()

$pluginRoot = Split-Path -Parent $PSScriptRoot
$caseRoot = Split-Path -Parent (Split-Path -Parent $pluginRoot)
$mcpPath = Join-Path $pluginRoot ".mcp.json"
$mermaidScript = Join-Path $PSScriptRoot "run-mermaid-mcp.ps1"
$plantumlScript = Join-Path $PSScriptRoot "run-plantuml-mcp.ps1"

$config = @{
  mcpServers = @{
    mermaid = @{
      command = "powershell"
      args = @(
        "-NoProfile",
        "-ExecutionPolicy",
        "Bypass",
        "-File",
        $mermaidScript
      )
    }
    plantuml = @{
      command = "powershell"
      args = @(
        "-NoProfile",
        "-ExecutionPolicy",
        "Bypass",
        "-File",
        $plantumlScript
      )
    }
  }
}

$json = $config | ConvertTo-Json -Depth 8
$json | Set-Content -LiteralPath $mcpPath -Encoding UTF8

$diagramRoot = Join-Path $caseRoot "generated-diagrams"
$mermaidRoot = Join-Path $diagramRoot "mermaid"
$plantumlRoot = Join-Path $diagramRoot "plantuml"

New-Item -ItemType Directory -Force -Path $diagramRoot | Out-Null
New-Item -ItemType Directory -Force -Path $mermaidRoot | Out-Null
New-Item -ItemType Directory -Force -Path $plantumlRoot | Out-Null

Write-Output "Updated MCP config: $mcpPath"
Write-Output "Mermaid output dir: $mermaidRoot"
Write-Output "PlantUML output dir: $plantumlRoot"
