---
name: patent-figure-planning
description: Use when the user needs patent figures planned or actually generated from text, including figure names, drawing relationships, numbering suggestions, source files, and rendered image outputs for a patent case.
---

# Patent Figure Planning

## When to use

Use this skill when the user wants:

- figure suggestions
- drawing instructions for a patent illustrator
- figure labels and element numbering
- a mapping from claim/spec content to drawings
- actual figure files instead of markdown-only descriptions

## Workflow

1. Read the core technical solution and claims skeleton.
2. Identify the minimum figure set needed to support understanding and claims.
3. Create case-local figure source files first:
   - use `.mmd` for Mermaid
   - use `.puml` when PlantUML is more suitable
4. Prefer diagram MCPs or local renderers when available:
   - use `plantuml` for cleaner system structure, sequence, and architecture diagrams
   - use `mermaid` for quick process flows and iteration during drafting
5. Save generated diagrams under the case-local `generated-diagrams/` folder when the MCPs are configured.
6. When Mermaid source files exist in a case folder, render actual images with `../../scripts/render-case-mermaid-diagrams.mjs` so the user gets `PNG` and `SVG`, not only `.md` or `.mmd`.
7. Verify the rendered files actually exist before saying the figures are complete.
8. For each figure, output:
   - figure title
   - required modules/elements
   - what relationships must be shown
   - label numbering suggestions
9. Ensure the figure set covers:
   - overall structure
   - core process
   - key constraint or data flow
   - important implementation example when needed

## Output shape

- Figure list
- Per-figure drawing instructions
- Suggested labels
- Suggested abstract figure
- Suggested rendering mode:
  - PlantUML
  - Mermaid
  - Manual CAD/SVG
- Source file paths
- Rendered image paths when generation succeeded

## Notes

- Avoid redundant figures that do not support the technical solution.
- If formulas, coordinates, or constraints are central, propose dedicated schematic figures.
- If the user asked for “图”, “附图”, or a complete package, do not treat markdown snippets alone as the final figure deliverable when rendering is available.
- If rendering is blocked, say exactly what was produced and what blocked image generation.
