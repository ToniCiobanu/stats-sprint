# One-time setup (about 20 minutes, mostly waiting)

Do this once, on the homelab, before lesson 1.4. Lesson 1.3 only needs DuckDB, which you already have.

## 1. Install R, the packages and Quarto

In VS Code, connected to the homelab, in `~/projects/stats-sprint`:

```bash
git pull
bash setup/install_r_quarto.sh
```

It asks for your sudo password once. It installs:

- **R** from CRAN's Ubuntu repo, so it's a current version, not Ubuntu's old one
- **R packages** for all three weeks: tidyverse, janitor, skimr, broom, here, scales, car, rsample, yardstick, palmerpenguins, arrow, duckdb, rmarkdown, knitr, and languageserver for VS Code. They come as prebuilt binaries from Posit Package Manager, so nothing compiles.
- **Quarto CLI**, the latest release

Re-running it is safe. It skips what's already there. That means you can ignore the `install.packages(...)` lines in the lessons: they're already done.

## 2. VS Code extensions

Extensions panel (Cmd+Shift+X), while connected to the homelab. For each one, click **Install in SSH: homelab**:

- **R** (REditorSupport)
- **Quarto** (Quarto)

Already installed from 1.1: Remote - SSH on the Mac side.

## 3. Check it all works

```bash
R --version | head -1        # R 4.4 or newer
quarto check                 # should end with all green ticks for R / knitr
duckdb --version
```

Then Cmd+Shift+P → **R: Create R terminal**, and run:

```r
library(tidyverse)
read_delim(here::here("data/raw/bank-full.csv"), delim = ";") |> nrow()   # 45211
```

If that prints 45211, you're done. Go to `lessons/SCHEDULE.md` and do the next unticked box.

## If something fails

- **A package fails to install:** read the last error line. It's almost always a missing system library (`libsomething-dev`). Install it with `sudo apt-get install libsomething-dev` and re-run the script.
- **`quarto check` says knitr isn't found:** re-run the script. It installs rmarkdown and knitr.
- **Plots don't appear in VS Code:** in the R terminal, run `plot(1:10)`. If nothing opens, check VS Code Settings → `r.plot.useHttpgd`. Turn it off if httpgd didn't install. Plots then open as images.

## The old Mac mini copy

An earlier version of lesson 1.4 had you clone the repo onto the Mac mini and work in Positron. Don't do that. If you already made that clone and changed anything in it, `git push` from the Mac once, then `git pull` on the homelab, and stop using the Mac copy.
