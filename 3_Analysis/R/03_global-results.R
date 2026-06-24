# ============================================================================
# 03_lemasson_metaanalysis.R  —  GLOBAL META-ANALYSIS (Part II of the paper)
# Question (RQ2): How big is the biodiversity effect of artificial marine
#   structures vs natural habitat, and how does it vary by structure type,
#   outcome and taxon?  -> reproduce Lemasson et al. 2024, then EXTEND.
#
# Effect size = Hedges' g (already calculated). We do NOT extract from PDFs.
# Method mirrors the source paper exactly: multilevel random-effects model
#   (effect sizes nested in studies) via metafor::rma.mv.
# Run 00_setup.R first.
# ============================================================================
source(here::here("3_Analysis", "R", "00_setup.R"))

# --- load the clean analysis dataset (555 effect sizes) ---------------------
dat <- read_excel(LEMASSON_XLSX, sheet = "DataforanalysisinR") %>%
  mutate(
    Hedgesg  = as.numeric(Hedgesg),
    HedgesSE = as.numeric(HedgesSE),
    vi       = HedgesSE^2,               # sampling variance (needed by rma.mv)
    across(c(StudyID, ESID, MMSType1, Outcome, Taxa, ComparisonType, SeabedType),
           as.factor)
  ) %>%
  filter(!is.na(Hedgesg), !is.na(vi), vi > 0)

cat("Effect sizes:", nrow(dat), "from", n_distinct(dat$StudyID), "studies\n")
# Positive Hedges' g = MORE of the outcome on the artificial structure than the
# natural-habitat comparator (interpretation depends on ComparisonType).

# ---------------------------------------------------------------------------
# 1. OVERALL MODEL — the headline (reproduces the paper's intercept model)
# ---------------------------------------------------------------------------
mod0 <- rma.mv(yi = Hedgesg, V = vi,
               random = ~ 1 | StudyID/ESID,   # ES nested within study
               data = dat, method = "REML")
summary(mod0)
cat("\nOverall mean Hedges' g =", round(coef(mod0), 3),
    " (95% CI", round(mod0$ci.lb, 3), "to", round(mod0$ci.ub, 3), ")\n")

# Multilevel heterogeneity (I^2 by level) — metafor.org method
i2_ml <- function(m) {
  W <- diag(1 / m$vi); X <- model.matrix(m)
  P <- W - W %*% X %*% solve(t(X) %*% W %*% X) %*% t(X) %*% W
  typ <- (m$k - m$p) / sum(diag(P))
  100 * m$sigma2 / (sum(m$sigma2) + typ)
}
cat("I^2 by level (between-study, within-study):", round(i2_ml(mod0), 1), "%\n")

# ---------------------------------------------------------------------------
# 2. MODERATORS — reproduce the paper's questions...
#    (use `mods = ~ factor - 1` so each coefficient is that group's mean effect)
# ---------------------------------------------------------------------------
fit_mod <- function(modvar) {
  rma.mv(Hedgesg, vi, mods = as.formula(paste0("~ ", modvar, " - 1")),
         random = ~ 1 | StudyID/ESID, data = dat, method = "REML")
}
mod_struct  <- fit_mod("MMSType1")        # structure type
mod_outcome <- fit_mod("Outcome")         # abundance / diversity / biomass ...
mod_taxa    <- fit_mod("Taxa")            # fish / invert / combined
mod_compare <- fit_mod("ComparisonType")  # natural reef vs sediment baseline

# ...and test whether each moderator explains variance (omnibus QM test)
cat("\n--- Does structure type matter? ---\n");   print(fit_mod_test <- rma.mv(Hedgesg, vi, mods = ~ MMSType1, random = ~1|StudyID/ESID, data = dat))

# ---------------------------------------------------------------------------
# 3. YOUR EXTENSION (the novel bit) — read a moderator through a DESIGN lens.
#    e.g. group structures into "reef-mimicking" vs "extraction/utility":
# ---------------------------------------------------------------------------
dat <- dat %>% mutate(
  design_class = case_when(
    grepl("reef|Shipwreck", MMSType1, ignore.case = TRUE) ~ "Reef-mimicking form",
    grepl("Oil|wind",       MMSType1, ignore.case = TRUE) ~ "Extraction/utility",
    TRUE ~ "Other"
  ) %>% as.factor()
)
mod_design <- rma.mv(Hedgesg, vi, mods = ~ design_class - 1,
                     random = ~1|StudyID/ESID, data = dat, method = "REML")
cat("\n--- Effect by architectural design class (your new question) ---\n")
print(summary(mod_design))

# ---------------------------------------------------------------------------
# 4. PLOTS — moderator means with 95% CI (orchard/forest style) + funnel
# ---------------------------------------------------------------------------
mod_means <- function(m, prefix, label) {
  tibble(
    level     = sub(paste0("^", prefix), "", rownames(m$b)),  # strip moderator name
    est       = m$b[, 1],
    lo        = m$ci.lb,
    hi        = m$ci.ub,
    moderator = label
  )
}
plot_df <- bind_rows(
  mod_means(mod_struct,  "MMSType1",       "Structure type"),
  mod_means(mod_outcome, "Outcome",        "Outcome"),
  mod_means(mod_taxa,    "Taxa",           "Taxa"),
  mod_means(mod_design,  "design_class",   "Design class (new)")
)

p_mod <- ggplot(plot_df, aes(est, level)) +
  geom_vline(xintercept = 0, linetype = 2, colour = "grey50") +
  geom_pointrange(aes(xmin = lo, xmax = hi)) +
  facet_grid(moderator ~ ., scales = "free_y", space = "free_y") +
  labs(x = "Hedges' g (mean ± 95% CI)", y = NULL,
       title = "Biodiversity effect of artificial marine structures",
       subtitle = "Lemasson et al. 2024 — reproduction + design-class extension") +
  theme_minimal(base_size = 12)
ggsave(file.path(FIG_DIR, "fig_meta_moderators.png"), p_mod,
       width = 7.5, height = 7, dpi = 300)

# Publication-bias check: contour-enhanced funnel + asymmetry test
png(file.path(FIG_DIR, "fig_meta_funnel.png"), width = 1800, height = 1500, res = 300)
funnel(mod0, level = c(90, 95, 99),
       shade = c("white", "grey55", "grey75"), refline = 0)
dev.off()
# funnel asymmetry as a moderator (Egger-type test for multilevel models):
egger_ml <- rma.mv(Hedgesg, vi, mods = ~ sqrt(vi),
                   random = ~1|StudyID/ESID, data = dat)
cat("\nFunnel-asymmetry (sqrt(vi)) test p =",
    round(egger_ml$pval[2], 4), "  (small p -> possible bias)\n")

cat("\n✅ Meta-analysis done. Figures in 3_Analysis/figures/.\n",
    "Report: overall g + CI, I^2, the moderator panel, funnel + asymmetry test.\n")
