---
name: computer-setup
description: Check that Computer Use is ready on this Windows PC and run one harmless test task. Use the first time someone sets up Computer Use, or when it can't see or control an app. Skip it for normal tasks.
---

# Computer setup

Walk the user through setup one step at a time. Wait for their answer after each step.

## 1. Settings
Ask the user to open **Settings → Computer use** in the ChatGPT desktop app and check:
- Under **Control**, **Any App** is on. If the row says **Install**, select it first.
- If they use Excel or Word, the add-ins for those apps are on too.

## 2. Work folder
Codex works inside a project folder. Without one, the first task can fail with a folder error.
Check that the current folder is the user's computer-use folder (by default `Documents\computer-use`) and that it has an `AGENTS.md` with the rules block. If not, tell them to run the installer or open that folder as the project.

## 3. Model
- Free plan: use the strongest model available. It works, but it guesses more.
- Plus or higher: pick **GPT-6.3 Astra**. High effort for tasks with decisions, low effort for simple clicking.

## 4. Test
Run exactly this, and nothing else:

```
@Computer open Notepad, type hello, and save it as test.txt in this folder
```

Then check that `test.txt` exists in the folder and contains `hello`. Report the result in one line.

## If it can't see or control an app
- The app must be visible on the active desktop. Minimized windows don't count.
- Computer Use takes the mouse and keyboard while it works. Tell the user not to touch them until it finishes.
- In a work account, the administrator may have turned Computer Use off.
