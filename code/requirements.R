# ============================================================
# SURROUND Service Utilization Analysis
# Package Installation
# ============================================================
# R version: 4.4.2

pkgs <- c(
  "haven",          # SAS data import
  "dplyr",          # Data manipulation
  "tidyr",          # Data reshaping
  "stringr",        # String operations
  "forcats",        # Factor handling
  "geepack",        # GEE models
  "lme4",           # GLMM (supplemental only)
  "broom",          # Model tidying
  "broom.mixed",    # Mixed model tidying
  "emmeans",        # Marginal means
  "ggplot2",        # Plotting
  "scales",         # Axis formatting
  "car",            # VIF diagnostics
  "knitr",          # Report generation
  "sandwich"        # Robust SEs
)

for (p in pkgs) {
  if (!requireNamespace(p, quietly = TRUE)) {
    install.packages(p, repos = "https://cran.r-project.org")
  }
  library(p, character.only = TRUE)
}

cat("All packages loaded successfully.\n")
cat("R version:", R.version.string, "\n")
cat("geepack version:", packageVersion("geepack"), "\n")
