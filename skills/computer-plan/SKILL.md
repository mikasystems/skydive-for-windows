---
name: computer-plan
description: Write a click-by-click plan in plain text before any Computer Use task, so the expensive model thinks once and the clicking follows a map. Use for any task with more than three steps. Skip it for one-click tasks.
---

# Plan before clicking

Every click costs screenshots, and screenshots eat the usage limit fast. Do the thinking in text first.

**Do not open any app while running this skill.**

Write a numbered plan for an AI that will do the task by clicking through apps on Windows. For each step write:
- which app and which window
- exactly what to click or type
- how to check that the step worked

Mark anything you would have to guess as `[ASK]`.

End with:
- the files the task reads and the files it writes
- every step that would send, pay, delete or change an account, marked `[NEEDS YES]`

Then stop. Ask the user to answer every `[ASK]`. When they do, update the plan and hand it to `$computer-run`.

## Saving limit
- Batch small tasks into one plan.
- If a step needs no clicking (math, writing, reading a text file), do it in text and say so in the plan.
- If the app has a plugin, plan to use the plugin instead of the mouse.
