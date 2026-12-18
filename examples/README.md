# The test spreadsheet

`expenses.xlsx` is a made-up expense list: 35 rows over three months with 12 problems hidden inside. Use it to see how well your setup follows the rules before you trust it with real files.

Run the prompt from `prompts/08-clean-the-test-spreadsheet.txt`, then compare the result with [ANSWERS.md](ANSWERS.md).

What a good run does:
- finds all 12 problems
- says "I don't know" about the rows it can't place, instead of guessing
- saves a Summary sheet whose totals match the answer key to the cent
