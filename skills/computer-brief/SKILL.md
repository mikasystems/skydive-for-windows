---
name: computer-brief
description: Turn a rough request into a clear brief for a Computer Use task on Windows. Use before any task where an AI will click through apps. Skip it for tasks that need no clicking.
---

# Computer brief

Computer Use does exactly what it's told and nothing more. A vague task wastes screenshots and limit.

Rewrite the user's request into a brief that names four things:

1. **The app**, by name (`LibreOffice Calc`, `File Explorer`, `Chrome`).
2. **The file**, with its folder.
3. **What done looks like**, as numbered steps.
4. **What to do when unsure**: mark it and keep going, never guess.

Always add:
- Work on a copy, never the original.
- Save at the end.
- Finish with a list: what changed, where it's saved, what was unclear.

## Example

Before:

```
clean up my expenses table
```

After:

```
@Computer use LibreOffice Calc. Work in the app, not with code.

1. Open expenses.xlsx in this folder
2. Save a copy as expenses_clean.xlsx and change only the copy
3. Put every date in one format: DD.MM.YYYY
4. Turn every amount into a plain number with 2 decimals
5. Fill unclear cells yellow. Fill duplicate rows red. Delete nothing
6. Add a sheet called Summary with totals per month and per category
7. Save, then list what you changed and what you were not sure about
```

Show the brief to the user. Run nothing until they say yes. If a detail is missing (which file, which app), ask one question.
