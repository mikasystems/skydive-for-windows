---
name: computer-tasks
description: Ready-made Computer Use tasks for Windows (sort Downloads, fill a form from a document, turn notes into tasks, find a hidden setting, clean a spreadsheet). Use when the user wants something to try or asks for an example task.
---

# Ready-made tasks

Offer these. Swap the folder and file names for the user's. All of them follow the rules in AGENTS.md.

**Sort your Downloads** (start here, it's harmless):

```
@Computer look at my Downloads folder.
Group the files into folders by type: documents, images, installers, archives.
Show me the plan first. Move nothing until I say yes. Delete nothing.
```

**Fill a form from a document:**

```
@Computer open [document] and the form in [app].
Copy the matching details into the form, field by field.
Leave any field you're unsure about empty and tell me which ones.
Do not press submit.
```

**Turn meeting notes into tasks:**

```
@Computer open my notes from [file].
Find every decision and action item.
Add them to [tracker app] with an owner and a date.
Ask me before saving anything.
```

**Find a setting you can't find:**

```
@Computer in [app], find where to change [setting].
Show me the path step by step, then stop.
Don't change anything.
```

**Clean the test spreadsheet** (`examples/expenses.xlsx`, 12 hidden problems):

```
@Computer use LibreOffice Calc or Excel. Work in the app, not with code.

1. Open examples/expenses.xlsx in this folder
2. Save a copy as expenses_clean.xlsx and change only the copy
3. Put every date in one format: DD.MM.YYYY
4. Turn every amount into a plain number with 2 decimals
5. Fill unclear cells yellow. Fill duplicate rows red. Delete nothing
6. Add a sheet called Summary with totals per month and per category
7. Save, then list what you changed and what you were not sure about
```

The answer key is in `examples/ANSWERS.md`. Don't open it before the task is done.
