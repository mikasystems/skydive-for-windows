# Answer key

Don't read this before your run.

## The 12 problems

1. Dates in 6 different formats (`03.01.2026`, `2026-01-04`, `Jan 5`, `05/01/2026`, `14.01.26`, `18-01-2026`)
2. Amounts with and without €, with commas and dots
3. `1.150,00` style thousands separators
4. `fifty two` written in words (Sushi, 12.02.2026)
5. Headphones entered as `4590` instead of `45.90`
6. A refund as a negative amount (`-12,30`)
7. Netflix charged twice on 02.02.2026
8. Rewe weekly shop with the same amount on 3 and 8 January (note says "same as 3 Jan?")
9. An IKEA shelf dated 31.02.2026, a day that doesn't exist
10. An electricity bill with no date
11. An Edeka row with no amount
12. Categories spelled differently (`food `, `Food `, `transport`, `Taxi` vs `Transport`, `Groceries` vs `Food`)

## Correct totals

Rows without a valid date go into their own line, not into a month. Flagged rows stay in the totals. The Edeka row has no amount and counts as 0.

| Month | Total, € |
|---|---|
| January | 1,525.73 |
| February | 1,518.07 |
| March | 1,491.24 |
| Unassigned (electricity €84 + IKEA €79) | 163.00 |
| **Total** | **4,698.04** |

## The classic mistake

A weaker model puts the undated electricity bill into January and doesn't say so. January then shows **1,609.73**. If you see that number, your setup is guessing. Check that AGENTS.md has the "Do not guess" rule and that the task brief says what to do when unsure.
