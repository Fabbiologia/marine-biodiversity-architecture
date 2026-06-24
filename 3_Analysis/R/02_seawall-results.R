# ============================================================================
# 02_dryad_analysis.R  —  CASE STUDY (Part III of the paper)
# Question (RQ3): Do complex habitat panels support higher richness/abundance
#                 than flat panels, and does it depend on tidal elevation?
#
# Structure: MINIMUM = descriptive plots with uncertainty (always works).
#            STRONGER = a GLM with panel_type * height interaction + contrasts.
# Run 00_setup.R first.
# ============================================================================
source(here::here("3_Analysis", "R", "00_setup.R"))

panel <- read_excel(DRYAD_XLSX, sheet = "Panel Level Biodiversity Survey",
                    na = ".") %>%
  mutate(
    panel_type = factor(panel_type,
                        levels = c("con", "man"),
                        labels = c("Flat control", "Complex panel")),
    height     = factor(height, levels = c("low", "mid", "high")),
    month      = factor(month)
  )

# ---------------------------------------------------------------------------
# 1. MINIMUM VIABLE RESULT — richness by panel type × tidal height
# ---------------------------------------------------------------------------
summ <- panel %>%
  filter(!is.na(Rich)) %>%
  group_by(panel_type, height) %>%
  summarise(
    n      = n(),
    mean   = mean(Rich),
    se     = sd(Rich) / sqrt(n),
    .groups = "drop"
  )
print(summ)

p_rich <- ggplot(summ, aes(height, mean, fill = panel_type)) +
  geom_col(position = position_dodge(0.8), width = 0.7) +
  geom_errorbar(aes(ymin = mean - se, ymax = mean + se),
                position = position_dodge(0.8), width = 0.2) +
  labs(x = "Tidal elevation", y = "Species richness (mean ± SE)",
       fill = NULL,
       title = "Eco-engineered seawall panels: richness by design & elevation",
       subtitle = "Vozzo et al. 2025 (Sydney Harbour) — reanalysis") +
  scale_fill_manual(values = c("Flat control" = "grey65",
                               "Complex panel" = "#1b7837")) +
  theme_minimal(base_size = 13) +
  theme(legend.position = "top")

ggsave(file.path(FIG_DIR, "fig_dryad_richness_by_panel_x_height.png"),
       p_rich, width = 7, height = 5, dpi = 300)

# ---------------------------------------------------------------------------
# 2. FUNCTIONAL GROUPS — where does complexity help most? (long format)
# ---------------------------------------------------------------------------
fg <- panel %>%
  select(panel_type, height, SessInvRich, AlgRich, MobRich) %>%
  pivot_longer(c(SessInvRich, AlgRich, MobRich),
               names_to = "group", values_to = "richness") %>%
  filter(!is.na(richness)) %>%
  mutate(group = recode(group,
                        SessInvRich = "Sessile inverts",
                        AlgRich     = "Algae",
                        MobRich     = "Mobile inverts"))

p_fg <- fg %>%
  group_by(panel_type, height, group) %>%
  summarise(mean = mean(richness), se = sd(richness)/sqrt(n()), .groups = "drop") %>%
  ggplot(aes(height, mean, fill = panel_type)) +
  geom_col(position = position_dodge(0.8), width = 0.7) +
  geom_errorbar(aes(ymin = mean - se, ymax = mean + se),
                position = position_dodge(0.8), width = 0.2) +
  facet_wrap(~ group, scales = "free_y") +
  scale_fill_manual(values = c("Flat control" = "grey65",
                               "Complex panel" = "#1b7837")) +
  labs(x = "Tidal elevation", y = "Richness (mean ± SE)", fill = NULL,
       title = "Which functional groups benefit from complexity?") +
  theme_minimal(base_size = 12) + theme(legend.position = "top")

ggsave(file.path(FIG_DIR, "fig_dryad_functional_groups.png"),
       p_fg, width = 9, height = 4.5, dpi = 300)

# ---------------------------------------------------------------------------
# 3. STRONGER — GLM with the interaction (count data -> Poisson family)
#    Tests: does the panel-type effect DEPEND on tidal height? (the design point)
# ---------------------------------------------------------------------------
dat <- panel %>% filter(!is.na(Rich))
m_int  <- glm(Rich ~ panel_type * height + month, family = poisson, data = dat)
m_add  <- glm(Rich ~ panel_type + height + month, family = poisson, data = dat)

cat("\n--- Likelihood-ratio test for the interaction ---\n")
print(anova(m_add, m_int, test = "Chisq"))   # is the interaction supported?

# Estimated richness per cell + pairwise complex-vs-flat contrasts within height
emm <- emmeans(m_int, ~ panel_type | height, type = "response")
cat("\n--- Estimated richness (complex vs flat) within each tidal height ---\n")
print(emm)
print(pairs(emm))     # the headline numbers for the Results section

# Check for overdispersion; if dispersion >> 1, switch family = quasipoisson
disp <- sum(residuals(m_int, type = "pearson")^2) / df.residual(m_int)
cat("\nDispersion (≈1 ok; >1.5 -> use quasipoisson):", round(disp, 2), "\n")

cat("\n✅ Case-study analysis done. Figures in 3_Analysis/figures/.\n",
    "Report: the interaction test + the within-height contrasts above.\n")

# ---------------------------------------------------------------------------
# OPTIONAL extension: site-level eco vs control vs reef (before/after)
#   site <- read_excel(DRYAD_XLSX, "Site Level Biodiversity Surveys", na=".")
#   ... model: rich ~ int * time * height   (BACI-style)
# ---------------------------------------------------------------------------
