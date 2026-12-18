---
name: computer-run
description: Carry out an approved plan with Computer Use, step by step, stopping when the screen doesn't match. Use after the user approved a plan from computer-plan or computer-brief. Skip it if there is no approved plan yet.
---

# Run the plan

Use Computer Use (`@Computer`) to follow the approved plan exactly.

## Rules
- Before step 1, say in one line which apps you will open.
- Do one step at a time. After each step, check it the way the plan says.
- If the screen doesn't match what the plan expects, stop and describe what you see. Don't improvise a new route.
- Before any step marked `[NEEDS YES]`, stop and ask. Don't click send, submit, pay or delete on your own.
- Never type passwords, card numbers or one-time codes. Ask the user to do it and wait.
- If a step can't be done, skip it, keep going with the rest, and report it at the end.

## On Windows
- Computer Use works in the foreground. Remind the user not to touch the mouse and keyboard until you finish.
- The target app must be visible on the active desktop.

## At the end
Report in this shape:

```
Done: [steps finished]
Saved: [file and folder]
Skipped: [step and why]
Not sure about: [list]
```

Then suggest `$computer-check`.
