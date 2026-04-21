---
name: patent-case-finalization
description: Use when the user wants all patent materials organized into a dedicated case folder with intake, draft, figures, README index, and verified rendered outputs instead of partial chat-only delivery.
---

# Patent Case Finalization

## When to use

Use this skill when the user:

- asks for a complete patent package rather than a partial answer
- wants a dedicated folder containing all patent materials
- says the agent required repeated reminders to finish drafting, figures, or archiving
- wants the case to be easy to reopen, review, or hand off later

## Workflow

1. Prefer an existing case-local folder. If none exists, create one with `../../scripts/new-patent-case.ps1`.
2. Ensure the standard structure exists:
   - `01_intake`
   - `02_draft`
   - `03_figures`
   - `04_notes`
3. Save or refresh the latest intake file, draft package, figure plan, and review notes into the case folder.
4. If `03_figures` contains Mermaid source files, render actual images with `../../scripts/render-case-mermaid-diagrams.mjs`.
5. Refresh the case `README` so it links to the intake, draft, figure plan, source files, and rendered image outputs.
6. Verify the key deliverables exist on disk before saying the case is complete.

## Completion gate

- Do not treat a chat answer as a finished patent package.
- Do not stop at `.md` or `.mmd` when the user clearly wants actual figures and rendering is available.
- Before claiming completion, verify at least:
  - one intake file
  - one draft package file
  - one figure plan file
  - figure source files when figures are requested
  - rendered `PNG` or `SVG` outputs when rendering is available
  - a top-level `README` index

## Output shape

- Case folder path
- Saved file inventory
- Missing items that still block a full delivery

## Notes

- Use this as the closing step after drafting and figure planning when the user wants a reusable case archive.
- Prefer refreshing existing files over scattering newer outputs into multiple unrelated locations.
