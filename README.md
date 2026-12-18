# Skydive for Windows

**An AI that clicks through your PC for you, built from what Windows already has: Computer Use in Codex as the hands, GPT-6.3 Astra as the brain, and a rules file that keeps it from doing anything you didn't say yes to.**

6 Codex skills · 1 AGENTS.md rules block · 9 copy-paste prompts · a test spreadsheet with 12 hidden problems · one install, one uninstall

[Install](#install) · [Quick start](#quick-start) · [Skills](#the-6-skills) · [Rules](#the-rules) · [Test it](#test-it-before-you-trust-it) · [Limits](#honest-limits) · [Uninstall](#uninstall) · [Sources](SOURCES.md)

> Not affiliated with OpenAI. Skydive is OpenAI's Mac-only feature. This repo is a do-it-yourself setup for Windows using features that ship today.

---

## Why

OpenAI's Skydive works on your screen with its own cursor. It's Mac only, and Windows is "coming soon".

Windows already has the hands: **Computer Use** is built into Codex and works on the free plan. What it doesn't have is judgment. Left alone, it does exactly what you typed and quietly guesses the rest.

This repo adds the missing parts:

| | What it does |
|---|---|
| **Brain** | GPT-6.3 Astra plans the whole job in text before the first click |
| **Rules** | AGENTS.md: work on a copy, never guess, never send, pay or delete without your yes |
| **Checks** | the AI reopens its own result and recalculates it before it says "done" |

## Install

**Option 1. Let Codex do it.** Open Codex and paste:

```
Download https://github.com/mikasystems/skydive-for-windows, read install.ps1
before you run it, explain in 3 lines what it will change, then run it.
```

**Option 2. One line in PowerShell:**

```powershell
irm https://raw.githubusercontent.com/mikasystems/skydive-for-windows/main/install.ps1 | iex
```

**Option 3. From a local copy:**

```powershell
git clone https://github.com/mikasystems/skydive-for-windows
cd skydive-for-windows
powershell -ExecutionPolicy Bypass -File .\install.ps1
```

What it changes:

```
%USERPROFILE%\.agents\skills\computer-*        6 skills Codex finds on its own
%USERPROFILE%\Documents\computer-use\
    AGENTS.md                                  the rules, between two markers
    prompts\                                   9 copy-paste prompts
    examples\expenses.xlsx                     the test spreadsheet
```

Your own lines in an existing AGENTS.md stay. Running it twice changes nothing. Use `-Folder "D:\somewhere"` for a different work folder.

## Quick start

1. **Turn on the hands.** ChatGPT desktop app → **Settings → Computer use** → under **Control**, turn on **Any App**. Using Excel or Word? Turn on their add-ins too.
2. **Open the work folder** `Documents\computer-use` as your project in Codex. Without a project folder the first task can fail with a folder error.
3. **Pick the brain.** Plus or higher: **GPT-6.3 Astra**. Free plan: the strongest model you have.
4. **Type `$computer-setup`.** It checks everything and runs one harmless test.
5. **Do a real task:** `$computer-brief` → `$computer-plan` → `$computer-run` → `$computer-check`.

While it works you'll see a blue highlight on the screen. That's how you know it has the mouse.

## The 6 skills

| Type this in Codex | What it does |
|---|---|
| `$computer-setup` | checks settings, folder and model, then runs a safe test |
| `$computer-brief` | turns "clean up my table" into a brief: app, file, steps, what to do when unsure |
| `$computer-plan` | writes the click-by-click plan in text first, marks guesses `[ASK]` and risky steps `[NEEDS YES]` |
| `$computer-run` | follows the approved plan step by step, stops when the screen doesn't match |
| `$computer-check` | reopens the saved file, recalculates totals, fixes what's wrong |
| `$computer-tasks` | ready-made tasks: sort Downloads, fill a form, notes to tasks, find a setting |

The order matters. **Plan in text, then click.** Every click costs screenshots, and screenshots eat your limit. Thinking once in text is the cheapest part of the whole job.

## The rules

Codex reads [AGENTS.md](AGENTS.md) before every task in the folder, so you never have to repeat yourself. The core of it:

```
## Never without my yes
- Send, post, submit, buy or pay.
- Delete anything, or empty a trash or recycle bin.
- Change passwords, sign-in details or account settings.
- Type passwords, card numbers or one-time codes. I enter those myself.
- Install, uninstall or update software.
```

The single most important line is **"If something has no clear answer, mark it and keep going. Do not guess."** The test below shows why.

## Test it before you trust it

`examples/expenses.xlsx` is a made-up expense list: 35 rows, three months, 12 problems hidden inside. Dates in 6 formats, `fifty two` in words, headphones entered as 4590, Netflix charged twice, an IKEA shelf dated February 31, a bill with no date.

Run `prompts/08-clean-the-test-spreadsheet.txt`, then compare with [examples/ANSWERS.md](examples/ANSWERS.md).

Our run, same file, same prompt, effort High:

```
                     Free model             GPT-6.3 Astra (Plus)
Time                 32 min 41 s            20 min 29 s
Problems found       11 of 12               12 of 12
January total        1,609.73 (wrong)       1,525.73 (correct)
Chart in the file    missing                saved
```

The free model took the bill with no date, put it in January, and never mentioned it. Astra moved both undated rows into an "Unassigned" line and left a note for every doubt. The smarter model was also 12 minutes faster: fewer wrong turns, fewer redos.

If your January shows **1,609.73**, your setup is guessing.

## Spend less limit

- **Plan in text first.** `$computer-plan` opens no apps.
- **Use plugins when they exist.** OpenAI's docs say to prefer them over the mouse.
- **Keep effort low** for simple clicking. Raise it when the task has decisions in it.
- **Batch small tasks** into one brief.
- **Don't click what you can type.** Writing, code and analysis are cheaper in a normal chat.

One full spreadsheet cleanup used about 65% of a 5-hour Plus limit in our test. Screenshots are heavy.

## Honest limits

- **It takes over your screen.** On Windows, Computer Use runs in the foreground. Your mouse and keyboard belong to it until it finishes. To keep working, run the ChatGPT desktop app inside a Windows virtual machine, or step away and follow along from the ChatGPT app on your phone.
- **The target app must be visible** on the active desktop.
- **It's slower than Skydive.** Minutes to tens of minutes per task.
- **Work accounts** may have Computer Use turned off by an administrator.

When Skydive reaches Windows, nothing here goes to waste. The rules, the plans and the checks work the same way.

## Uninstall

```powershell
powershell -ExecutionPolicy Bypass -File .\uninstall.ps1
```

Removes the 6 skills and the rules block. Your own AGENTS.md lines, edited prompts and result files stay.

## Development

```powershell
powershell -ExecutionPolicy Bypass -File .\tests\install.tests.ps1
```

The tests install into a temp folder, never your real profile. CI runs them on Windows PowerShell 5.1 and PowerShell 7 on every push.

## License

MIT. See [LICENSE](LICENSE).
