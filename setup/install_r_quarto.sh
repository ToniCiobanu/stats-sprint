#!/usr/bin/env bash
# One-time setup for the Stats Sprint on the homelab (Ubuntu).
# Installs R from CRAN, the R packages the lessons use, and the Quarto CLI.
# Run from the repo folder:  bash setup/install_r_quarto.sh
# Safe to re-run: it skips anything already installed.
set -euo pipefail

CODENAME="$(lsb_release -cs)"
ARCH="$(dpkg --print-architecture)"

echo "==> 1/4 System libraries R packages need"
sudo apt-get update -qq
sudo apt-get install -y --no-install-recommends \
  software-properties-common dirmngr wget curl ca-certificates gnupg \
  libcurl4-openssl-dev libssl-dev libxml2-dev libfontconfig1-dev \
  libharfbuzz-dev libfribidi-dev libfreetype6-dev libpng-dev libtiff-dev libjpeg-dev

echo "==> 2/4 R (from CRAN's Ubuntu repo, so it's a current version)"
if ! command -v R >/dev/null 2>&1; then
  wget -qO- https://cloud.r-project.org/bin/linux/ubuntu/marutter_pubkey.asc \
    | sudo tee /etc/apt/trusted.gpg.d/cran_ubuntu_key.asc >/dev/null
  sudo add-apt-repository -y "deb https://cloud.r-project.org/bin/linux/ubuntu ${CODENAME}-cran40/"
  sudo apt-get update -qq
  sudo apt-get install -y --no-install-recommends r-base r-base-dev
fi
R --version | head -1

echo "==> 3/4 R packages (prebuilt binaries from Posit Package Manager, so no 30-minute compiles)"
# Point R at the binary repo for every future install.packages() too.
if ! grep -q packagemanager.posit.co "$HOME/.Rprofile" 2>/dev/null; then
  cat >> "$HOME/.Rprofile" <<RPROFILE
options(
  repos = c(CRAN = "https://packagemanager.posit.co/cran/__linux__/${CODENAME}/latest"),
  HTTPUserAgent = sprintf("R/%s R (%s)", getRversion(),
    paste(getRversion(), R.version["platform"], R.version["arch"], R.version["os"]))
)
RPROFILE
fi
Rscript -e '
lib <- Sys.getenv("R_LIBS_USER"); dir.create(lib, recursive = TRUE, showWarnings = FALSE); .libPaths(lib)
pkgs <- c("tidyverse", "janitor", "skimr", "broom", "here", "scales",      # weeks 1-3
          "car", "rsample", "yardstick", "palmerpenguins",                  # week 2
          "arrow", "duckdb",                                                # week 3, read DuckDB/Parquet from R
          "rmarkdown", "knitr",                                             # Quarto renders R through these
          "languageserver", "jsonlite")                                     # VS Code R extension
need <- setdiff(pkgs, rownames(installed.packages()))
if (length(need)) install.packages(need, lib = lib, Ncpus = 4)
# Optional: nicer plot viewer in VS Code. Fine if it fails.
if (!requireNamespace("httpgd", quietly = TRUE))
  try(install.packages("httpgd", lib = lib, repos = c("https://nx10.r-universe.dev", getOption("repos"))))
cat("Installed:", paste(intersect(pkgs, rownames(installed.packages())), collapse = ", "), "\n")
'

echo "==> 4/4 Quarto CLI"
if ! command -v quarto >/dev/null 2>&1; then
  URL="$(curl -fsSL https://api.github.com/repos/quarto-dev/quarto-cli/releases/latest \
    | grep -o "https://[^\"]*linux-${ARCH}\.deb" | head -1)"
  wget -qO /tmp/quarto.deb "$URL"
  sudo apt-get install -y /tmp/quarto.deb
  rm -f /tmp/quarto.deb
fi
quarto --version

echo
echo "Done. Check with:  quarto check   and, in R:  library(tidyverse)"
