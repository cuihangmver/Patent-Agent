import fs from "node:fs";
import path from "node:path";
import { renderMermaid } from "../node_modules/mcp-mermaid/build/utils/render.js";

const figuresDir = process.argv[2];

if (!figuresDir) {
  console.error("Usage: node render-case-mermaid-diagrams.mjs <figures-dir>");
  process.exit(1);
}

const resolvedFiguresDir = path.resolve(figuresDir);

if (!fs.existsSync(resolvedFiguresDir)) {
  console.error(`Figures directory not found: ${resolvedFiguresDir}`);
  process.exit(1);
}

const sourceFiles = fs
  .readdirSync(resolvedFiguresDir)
  .filter((name) => name.toLowerCase().endsWith(".mmd"))
  .sort();

if (sourceFiles.length === 0) {
  console.error(`No .mmd files found in: ${resolvedFiguresDir}`);
  process.exit(1);
}

const outputDir = path.join(resolvedFiguresDir, "generated-diagrams", "mermaid");
fs.mkdirSync(outputDir, { recursive: true });

for (const filename of sourceFiles) {
  const baseName = path.basename(filename, ".mmd");
  const sourcePath = path.join(resolvedFiguresDir, filename);
  const mermaid = fs.readFileSync(sourcePath, "utf8");
  const { svg, screenshot } = await renderMermaid(mermaid, "default", "white");

  if (!svg || !screenshot) {
    throw new Error(`Failed to render diagram: ${filename}`);
  }

  const svgPath = path.join(outputDir, `${baseName}.svg`);
  const pngPath = path.join(outputDir, `${baseName}.png`);

  fs.writeFileSync(svgPath, svg, "utf8");
  fs.writeFileSync(pngPath, screenshot);

  console.log(`Rendered ${baseName}`);
  console.log(`  SVG: ${svgPath}`);
  console.log(`  PNG: ${pngPath}`);
}
