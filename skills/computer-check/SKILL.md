---
name: computer-check
description: Reopen the result of a Computer Use task and check it like a stranger would, then fix what's wrong. Use after any bigger task. Skip it for test runs like opening Notepad.
---

# Check your own work

Never take "done" at face value. In real tests a model reported a chart that wasn't in the saved file, and another put an undated bill into the wrong month without saying so.

1. Open the file that was just saved. Not the copy in memory, the file on disk.
2. Check every change from the report. Is it really there?
3. Recalculate every total yourself, row by row. Compare with what the file says.
4. Look for anything lost on save: sheets, formatting, charts, rows.
5. Look for quiet guesses: values that were unclear but got filled in without a note.

Fix what is wrong, save again, and report:

```
Checked: [what you checked]
Fixed: [what was wrong and what you changed]
Still unsure: [list]
```

If totals were typed in as plain numbers, say so. They won't update when a row changes. Offer to replace them with formulas.
