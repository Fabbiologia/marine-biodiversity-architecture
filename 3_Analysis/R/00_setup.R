# ============================================================================
# 00_setup.R  —  Install everything, set up paths. RUN THIS ONCE FIRST.
# ----------------------------------------------------------------------------
# HOW TO USE
#   1. Open  marine-biodiversity-architecture.Rproj  in RStudio
#      (double-click it). That sets the working directory to the project root,
#      so every path below "just works".
#   2. Run this whole script once (Ctrl/Cmd+Shift+S, or select all + Run).
#   3. Then run 01_, 02_, 03_, 04_ in order.
# ============================================================================

# --- packages we need -------------------------------------------------------
pkgs <- c(
  "tidyverse",   # data wrangling + ggplot2
  "readxl",      # read .xlsx files
  "metafor",     # meta-analysis (rma.mv) — same engine as the source paper
  "here",        # robust file paths from the project root
  "janitor",     # clean_names() for tidy column names
  "broom",       # tidy model output
  "emmeans"      # pairwise contrasts for the case study
)

to_install <- pkgs[!pkgs %in% rownames(installed.packages())]
if (length(to_install)) {
  message("Installing: ", paste(to_install, collapse = ", "))
  install.packages(to_install)
}
invisible(lapply(pkgs, library, character.only = TRUE))

# --- project paths ----------------------------------------------------------
# `here()` anchors to the folder containing the .Rproj file.
DATA_DIR  <- here::here("2_Data")
FIG_DIR   <- here::here("3_Analysis", "figures")
DRYAD_XLSX    <- file.path(DATA_DIR, "seawall-study",
                           "Vozzo_et_al._Vertical_Zonation_Data_revised.xlsx")
LEMASSON_XLSX <- file.path(DATA_DIR, "global-study",
                           "SF2_analysis_datasheet.xlsx")

# --- sanity check -----------------------------------------------------------
stopifnot(
  "Seawall data not found — check 2_Data/seawall-study/" = file.exists(DRYAD_XLSX),
  "Global data not found — check 2_Data/global-study/"   = file.exists(LEMASSON_XLSX)
)
cat("\n✅ Setup complete. Data files found:\n  -", basename(DRYAD_XLSX),
    "\n  -", basename(LEMASSON_XLSX),
    "\nFigures will be saved to:", FIG_DIR, "\n")
