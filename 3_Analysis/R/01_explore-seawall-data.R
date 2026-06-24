# ============================================================================
# 01_dryad_explore.R  —  Load and look at the seawall (Vozzo 2025) data.
# Goal: confirm it loads, understand the structure, see the key variables.
# Run 00_setup.R first.
# ============================================================================
source(here::here("3_Analysis", "R", "00_setup.R"))

# The workbook has 3 tabs. List them:
excel_sheets(DRYAD_XLSX)
#  [1] "Site Level Biodiversity Surveys"  "Panel Level Biodiversity Survey"
#  [3] "Vertical Extent"

# --- Tab 2: PANEL LEVEL — the cleanest design contrast ----------------------
# complex 'man' panels vs flat 'con' panels, across tidal heights & time.
panel <- read_excel(DRYAD_XLSX, sheet = "Panel Level Biodiversity Survey",
                    na = ".")                      # "." means NA in this file

cat("\nPanel-level data:", nrow(panel), "rows,", ncol(panel), "cols\n")
panel %>% count(panel_type, height) %>% print(n = Inf)
#   panel_type: con = flat control panel | man = complex 'mangrove' panel
#   height:     low / mid / high intertidal

# Key response variables already in the file (no need to recompute):
#   Rich      = total species richness
#   SessInvRich / AlgRich / MobRich = functional-group richness
#   SessInvAbun / AlgAbun / MobAbun = functional-group abundance
panel %>% select(panel_type, height, month, Rich,
                 SessInvRich, AlgRich, MobRich) %>% glimpse()

# --- Tab 1: SITE LEVEL — eco vs control seawall vs natural reef -------------
site <- read_excel(DRYAD_XLSX, sheet = "Site Level Biodiversity Surveys",
                   na = ".")
cat("\nSite-level data:", nrow(site), "rows\n")
site %>% count(int, time, height) %>% print(n = Inf)
#   int: reef (natural reference) | con (control seawall) | eco (eco-engineered)

# --- Tab 3: VERTICAL EXTENT — the 'vertical zoning' story -------------------
vert <- read_excel(DRYAD_XLSX, sheet = "Vertical Extent", na = ".")
vert %>% count(int, species) %>% print(n = Inf)

cat("\n✅ Dryad data loaded. Next: 02_dryad_analysis.R\n")
