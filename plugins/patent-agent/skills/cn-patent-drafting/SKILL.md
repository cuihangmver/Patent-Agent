---
name: cn-patent-drafting
description: Use when the user wants a Chinese invention patent draft, including specification, claims, abstract, figure notes, or a complete case package, based on a structured technical brief or completed intake template.
---

# CN Patent Drafting

## When to use

Use this skill when the user wants:

- a formal Chinese patent application draft
- a technical disclosure converted into patent language
- a complete package with claims, specification, abstract, and figure planning
- a case-local draft package that should be saved into files instead of being left only in chat output

## Workflow

1. Read the structured brief from the intake stage.
2. Read `../../workflows/cn-patent-workflow.md`.
3. Decide the protection object:
   - system
   - method
   - device
   - equipment
   - storage medium
4. If the user says “编写”“起草”“按交底输出” or asks for a complete package, assume the task is not finished until the written outputs have been saved into files.
5. Draft in this order:
   - protection strategy
   - specification
   - claims
   - abstract
   - figure list and labels
6. Ensure every claim feature is supported by the specification.
7. If a case-local folder already exists, save or refresh the draft files inside that folder. If the user is clearly asking for a dedicated case package, create or refresh the standard structure:
   - `01_intake`
   - `02_draft`
   - `03_figures`
   - `04_notes`
8. If figures are part of the requested deliverable, hand off to `patent-figure-planning` before treating the package as complete.
9. If the user wants an organized delivery folder, use `patent-case-finalization` as the closing step.

## Drafting rules

- Write in formal application style, not product pitch style.
- Always connect:
  - technical problem
  - technical solution
  - beneficial effect
- For AI/software topics, explicitly tie algorithm behavior to data sources, devices, control actions, or physical results.
- Prefer concrete modules, steps, interfaces, thresholds, constraints, or formulas over vague effects.
- Rewrite platform words such as `agent`, `skill`, `MCP`, and `RAG` into patent-friendly technical expressions unless the user explicitly asks to preserve engineering terms.
- Default to method as the main protection object when the brief centers on a processing pipeline, while still considering system, device, and storage medium as parallel protection objects when support exists.

## Completion gate

- Do not stop after protection strategy if the user asked for drafting.
- Do not leave the result only as a chat response when the user asked for files, folders, full package output, or repeated follow-up completion.
- Before claiming completion, verify that at least the following exist in saved form:
  - draft package file
  - claims
  - abstract
  - figure plan
  - missing or risky points
- If a case-local folder exists, refresh the files there rather than scattering newer outputs into unrelated locations.

## Output shape

- Protection strategy
- Formal draft
- Figure plan
- Missing or risky points
- Saved file paths when outputs were written to disk
