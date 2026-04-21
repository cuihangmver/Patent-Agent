import fs from "node:fs";
import path from "node:path";
import { fileURLToPath } from "node:url";
import { renderMermaid } from "../../plugins/patent-agent/node_modules/mcp-mermaid/build/utils/render.js";

const __filename = fileURLToPath(import.meta.url);
const __dirname = path.dirname(__filename);

const outputDir = path.join(__dirname, "generated-diagrams", "mermaid");

const diagrams = [
  "fig01_system_block",
  "fig02_method_flow",
  "fig03_pairing_schematic",
  "fig04_knowledge_analysis_flow",
  "fig05_result_output",
];

fs.mkdirSync(outputDir, { recursive: true });

for (const name of diagrams) {
  const sourcePath = path.join(__dirname, `${name}.mmd`);
  const mermaid = fs.readFileSync(sourcePath, "utf8");
  const { svg, screenshot } = await renderMermaid(mermaid, "default", "white");

  if (!svg || !screenshot) {
    throw new Error(`Failed to render diagram: ${name}`);
  }

  const svgPath = path.join(outputDir, `${name}.svg`);
  const pngPath = path.join(outputDir, `${name}.png`);

  fs.writeFileSync(svgPath, svg, "utf8");
  fs.writeFileSync(pngPath, screenshot);

  console.log(`Rendered ${name}`);
  console.log(`  SVG: ${svgPath}`);
  console.log(`  PNG: ${pngPath}`);
}
