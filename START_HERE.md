# Start here

Everything for the Stats Sprint lives in this repo, on the homelab. The Mac mini and MacBook don't store anything: they're screens that connect with VS Code over SSH. One copy of the code, one copy of the data, nothing to sync.

## Every session, in order

1. VS Code → bottom-left `><` button → **Connect to Host** → `homelab`.
2. **File → Open Folder** → `~/projects/stats-sprint`.
3. Terminal (Ctrl+`): `git pull`
4. Open `lessons/SCHEDULE.md` and find the next unticked box. Open its lesson file and press **Cmd+Shift+V** to read it formatted.
5. Work for about an hour. Stop when the box is done, or when the hour is up.
6. Tick the box in `lessons/SCHEDULE.md` (and any finished items in `assignments/`), then:
   `git add -A && git commit -m "1.4a" && git push`

You shouldn't need to ask Claude what to do next. The answer is the next unticked box in `lessons/SCHEDULE.md`. (Re-planned Dec 9: the dates in `lessons/README.md` and in the assignment titles are out of date.)

## What's where

```
~/projects/stats-sprint/
  START_HERE.md        this file
  SETUP.md             one-time install (R, packages, Quarto, VS Code extensions)
  lessons/
    SCHEDULE.md        milestones + tick boxes, about 1 hour each. Open this first, every time.
    README.md          the rules and the "when you're stuck" checklist (its dates are out of date)
    1.3-....md         one file per session: why, learn, worked example, your turn, checks, done when
    warmups.md         probability warm-ups for sessions 2.1 to 3.3
  assignments/
    a1-...md           Assignment 1 spec + checklist (due Dec 9)
    a2-...md           Assignment 2 spec + checklist (due Dec 13)
    final-...md        Final project spec + checklist (due Dec 21)
  notes.md             your one-line warm-up summaries
  sql/                 numbered queries you write: 01_explore.sql, 02_conversion.sql, ...
  notebooks/           R scripts for exploring: 01_explore.R, 02_inference.R, ...
  reports/             Quarto reports (a1.qmd, a2.qmd) and their rendered HTML
  src/                 reusable code (Term 2, Python)
  data/raw/            downloaded CSVs (not in git)
  data/processed/      bank.duckdb, bank_model.parquet (not in git)
  setup/               the install script
```

`data/` is gitignored, so the data only exists on the homelab. If you ever re-clone the repo, download the CSVs again (links in the lessons).

## Tools and where each one runs

| Tool | What it's for | Runs on | How you open it |
|---|---|---|---|
| VS Code + Remote-SSH | Editor, terminal, file browser | Mac mini / MacBook, connected to homelab | The `><` button |
| DuckDB CLI | Writing and running SQL | homelab | Terminal: `duckdb data/processed/bank.duckdb` |
| R + tidyverse | Stats, models, charts | homelab | Cmd+Shift+P → **R: Create R terminal** |
| VS Code R extension | Send lines with Cmd+Enter, view plots | homelab (installed "in SSH: homelab") | Automatic in `.R` files |
| Quarto | Turns `.qmd` into an HTML report | homelab | `quarto render reports/a1.qmd` |
| Git + GitHub | Saves your work, your portfolio | homelab, pushes to github.com/ToniCiobanu/stats-sprint | Terminal |
| Mac browser | Kaggle downloads, viewing reports | Mac | Drag downloads onto `data/raw/` in VS Code's Explorer |

The overview of the whole bootcamp (levels, Term 2, side quests) stays in The Analyst Gauntlet doc. For the sprint, these files are what you work from.
