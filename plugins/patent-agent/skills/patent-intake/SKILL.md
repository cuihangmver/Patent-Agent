---
name: patent-intake
description: Use when the user wants to start a patent case from rough notes, voice-to-text, or incomplete invention disclosure material and needs it normalized into a structured Chinese patent brief using the bundled intake template.
---

# Patent Intake

## When to use

Use this skill when the user:

- only has a title, innovation points, and rough idea
- has scattered notes that need to become a patent brief
- needs to know what information is still missing before drafting

## Workflow

1. Load `../../templates/patent-intake-template.md`.
2. Map user input into the template fields.
3. Mark each section as:
   - complete
   - partially complete
   - missing
4. Only ask follow-up questions for missing items that would materially affect the claims strategy.
5. Output a normalized brief before attempting full drafting.

## Output shape

- Information completeness summary
- Filled structured brief
- Missing critical items
- Suggested protection direction

## Notes

- Do not jump directly into polished patent prose if the input is still fragmented.
- Convert marketing language into technical language.
- Extract modules, steps, constraints, formulas, interfaces, and effects wherever possible.
