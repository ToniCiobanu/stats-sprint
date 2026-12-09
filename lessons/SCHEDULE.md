# Stats Sprint · Schedule (re-planned Dec 9)

**This file replaces the dates in `README.md` and in the assignment titles.** The lesson files themselves haven't changed.

## How it works

- **About 1 hour a day, whenever suits you.** Do the next unticked box below, tick it, commit. That's a full day.
- **Calendar blocks are suggestions.** Move them, shorten them, or skip them. A skipped day costs nothing, because the next box is still the next box.
- **Each box is about an hour.** "a" is usually the lesson's *Learn* and *Worked example*, and "b" is *Your turn*, *Sanity checks* and *Done when*. If a box runs long, stop at the hour and pick it up tomorrow.
- **Milestones have spare days built in.** If you miss one, push what exists and keep going. The next milestone only moves if it has to.
- **Stuck for 15 minutes?** Write down what you tried, move to the next box, and send Claude one message with all your questions at the end.

Every session: VS Code → Connect to Host `homelab` → open `~/projects/stats-sprint` → `git pull` → this file.
When you're done: tick the box, then `git add -A && git commit -m "1.3a" && git push`.

## Milestone 1 · Assignment 1 (bank marketing EDA) · target Wed Dec 23

- [ ] **1.3a** SQL: [Learn + worked example](1.3-sql-groupby-case.md)
- [ ] **1.3b** SQL: the six A1 queries in `sql/02_conversion.sql`, sanity-checked, pushed
- [ ] **1.4a** R: [setup (once) + Learn + worked example](1.4-r-dplyr.md)
- [ ] **1.4b** R: the same six numbers in dplyr, matching
- [ ] **1.5a** ggplot2: [Learn + worked example](1.5-ggplot-quarto.md)
- [ ] **1.5b** Quarto: 3 charts in `reports/a1.qmd`, rendered
- [ ] **Quiz 1**: [45 min, closed book, no AI](1.6-quiz1-finish-a1.md). Any day.
- [ ] **1.6** Three findings + README, pushed. **A1 done.**

**Dec 24 to 27: off.** Shifts and Christmas. Nothing is scheduled.

## Milestone 2 · Assignment 2 (insurance charges regression) · target Wed Jan 13

This is the piece to show Penny, since it's insurance data.

- [ ] **2.1a** Inference: [Learn + worked example](2.1-inference.md)
- [ ] **2.1b** Inference: Your turn (CIs + the three tests, each in plain English)
- [ ] **2.2a** Linear regression I: [setup (insurance.csv) + Learn + worked example](2.2-linear-regression-1.md)
- [ ] **2.2b** Linear regression I: Your turn
- [ ] **2.3a** Linear regression II: [Learn + worked example](2.3-linear-regression-2.md)
- [ ] **2.3b** Linear regression II: Your turn (reference levels, smoker × BMI, log outcome)
- [ ] **2.4a** Diagnostics: [Learn + worked example](2.4-diagnostics-validation.md)
- [ ] **2.4b** Validation: train/test split, 3 models, RMSE table
- [ ] **2.5a** Write-up: [`reports/a2.qmd`](2.5-a2-writeup-quiz2.md)
- [ ] **2.5b** README + read your coefficients out loud, pushed. **A2 done.**
- [ ] **Quiz 2**: closed book, no AI. Any day.

**Week of Jan 11: email Penny, by Fri Jan 15.** Link A2 if it's done. If it isn't, send it anyway with A1. The email doesn't wait for the project.

## Milestone 3 · Final project ("Who says yes?", logistic regression) · target Sun Jan 31

- [ ] **3.1a** [Modeling table in SQL + Learn](3.1-logistic-regression-1.md)
- [ ] **3.1b** Worked example + Your turn (odds ratios)
- [ ] **3.2a** Evaluation: [Learn + code pattern](3.2-logistic-evaluation.md)
- [ ] **3.2b** Evaluation: Your turn (confusion matrix, AUC, gains table)
- [ ] **3.3a** [GLM family (30 min) + start the write-up](3.3-glms-final-writeup.md)
- [ ] **3.3b** Final write-up: README with both tables
- [ ] **Final exam**: 90 min, closed book, no AI ([spec](../assignments/final-who-says-yes.md)). Any day.
- [ ] **Polish + push**: recommendation, limitations, re-run from a clean clone. **Sprint done.**

## After the sprint

Term 2 (Python, then the Level 1 to 6 checkpoints) starts **Mon Feb 1**, also at about 1 hour a day. Every Term 2 date moved 4 weeks later, and Level 6 now ends Aug 22.

## Optional, never required

The probability warm-ups in [warmups.md](warmups.md), and anything a lesson marks OPTIONAL. When you're short on time, drop those first. Never skip a box's *Done when*.
