# Stats Sprint · Lessons
## How to use these files

The calendar event tells you **when**. These files tell you **what and how**. Open the lesson file that matches the event title and work top to bottom. You shouldn't need to ask Claude for anything in a normal session.

Every lesson has the same shape:

1. **Why:** what the skill is for in an analyst job.
2. **Learn:** the concept, explained.
3. **Worked example:** code that runs, on a *different* column than your assignment, so you see the pattern without getting the answer handed to you.
4. **Your turn:** the assignment tasks. You write these.
5. **Sanity checks:** how to know your answer is right without asking anyone.
6. **Done when:** stop when this is true.

### When you're stuck (do this before asking Claude)

1. **Read the error's last line.** It usually names the problem: a column that doesn't exist, a type mismatch, or a missing package.
2. **Check names and types.** SQL: `DESCRIBE bank;` R: `glimpse(df)`. Half of all bugs are a misspelled column or the wrong type.
3. **Shrink it.** Run the query or pipe one step at a time (in R, highlight up to one `|>` and run). Find the step where the output stops looking right.
4. **Look at the data.** `SELECT * FROM bank LIMIT 10;` or `head(df)`. Is the value spelled the way you think?
5. **Docs, not AI:** DuckDB docs (duckdb.org/docs), R for Data Science 2e (r4ds.hadley.nz), `?function_name` in R.
6. **15-minute rule:** stuck for 15 minutes after steps 1 to 5? Write down what you tried, skip to the next task, and batch your questions into **one** message to Claude at the end of the session.

### Rules that don't change

- You write the code. Worked examples are patterns to adapt, not answers to paste.
- Commit at the end of every session, even if it's broken: `git add -A && git commit -m "wip 1.4" && git push`.
- Quizzes and exams: no AI, autocomplete off.
- Running behind? Drop the OPTIONAL items first, never the DONE WHEN.

## Schedule

Change `[ ]` to `[x]` when a session's "Done when" is true, then commit. Sessions 1.1 and 1.2 are done (1.2 was merged into 1.3).

| Done | Date | Time | Session |
|---|---|---|---|
| [ ] | Mon Dec 7 | 10:00 am to 12:30 pm | [1.3 SQL: CASE and the six A1 queries](1.3-sql-groupby-case.md) |
| [ ] | Mon Dec 7 | 2:00 to 4:30 pm | [1.4 R: tidyverse, matching the six numbers in dplyr](1.4-r-dplyr.md) |
| [ ] | Tue Dec 8 | 9:00 to 11:30 am | [1.5 R: ggplot2 and Quarto](1.5-ggplot-quarto.md) |
| [ ] | Wed Dec 9 | 9:00 to 9:45 am | [Quiz 1](1.6-quiz1-finish-a1.md) (first half of the 1.6 file) |
| [ ] | Wed Dec 9 | 9:45 to 11:30 am | [1.6 Finish and push Assignment 1](1.6-quiz1-finish-a1.md) |
| [ ] | Thu Dec 10 | 7:00 to 9:00 pm | [2.1 Inference essentials: CIs and hypothesis tests](2.1-inference.md) |
| [ ] | Fri Dec 11 | 9:00 to 11:00 am | [2.2 Linear regression I: simple and multiple](2.2-linear-regression-1.md) |
| [ ] | Sat Dec 12 | 10:00 am to 12:30 pm | [2.3 Linear regression II: categorical and interaction](2.3-linear-regression-2.md) |
| [ ] | Sat Dec 12 | 2:00 to 4:00 pm | [2.4 Diagnostics and validation](2.4-diagnostics-validation.md) |
| [ ] | Sun Dec 13 | 10:00 am to 12:30 pm | [2.5 Assignment 2 write-up](2.5-a2-writeup-quiz2.md) |
| [ ] | Sun Dec 13 | 2:00 to 3:00 pm | [Quiz 2](2.5-a2-writeup-quiz2.md) (end of the 2.5 file) |
| [ ] | Tue Dec 15 | 7:00 to 9:00 pm | [3.1 Logistic regression I](3.1-logistic-regression-1.md) |
| [ ] | Wed Dec 16 | 7:00 to 9:00 pm | [3.2 Logistic regression II: evaluation](3.2-logistic-evaluation.md) |
| [ ] | Thu Dec 17 | 7:00 to 9:00 pm | [3.3 GLMs, start the final write-up](3.3-glms-final-writeup.md) |
| [ ] | Fri Dec 18 | 9:00 to 10:30 am | Final exam (spec in [the final project](../assignments/final-who-says-yes.md)) |
| [ ] | Mon Dec 21 | 10:00 am to 1:00 pm | 3.4 Final project work block: work through [the final project checklist](../assignments/final-who-says-yes.md) |

Deliverables: [Assignment 1](../assignments/a1-bank-marketing-eda.md) (due Dec 9) · [Assignment 2](../assignments/a2-insurance-regression.md) (due Dec 13) · [Final project](../assignments/final-who-says-yes.md) (due Dec 21) · [Probability warm-ups](warmups.md) (sessions 2.1 to 3.3)
