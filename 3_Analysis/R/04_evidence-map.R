# ============================================================================
# 04_evidence_map.R  —  EVIDENCE MAP + HARVEST PLOT (Part I of the paper)
# Builds the two synthesis figures from YOUR coded studies.
#
# Input: 3_Analysis/my-evidence-coding.csv  (you fill this as you code papers).
# This script ships with a tiny EXAMPLE so it runs today; once you type real
# rows into my-evidence-coding.csv, it uses your file automatically.
# Run 00_setup.R first.
# ============================================================================
source(here::here("3_Analysis", "R", "00_setup.R"))

coding_path <- here::here("3_Analysis", "my-evidence-coding.csv")

ev <- NULL
if (file.exists(coding_path)) {
  ev <- readr::read_csv(coding_path, comment = "#", show_col_types = FALSE) %>%
    filter(!is.na(design_feature), design_feature != "")   # drop blank rows
  if (nrow(ev) == 0) ev <- NULL
}
if (!is.null(ev)) {
  message("Using your coded data: ", coding_path, "  (", nrow(ev), " rows)")
} else {
  message("my-evidence-coding.csv has no rows yet — using built-in EXAMPLE rows. ",
          "Type your coded studies into my-evidence-coding.csv, then rerun this script.")
  ev <- tribble(
    ~study_id, ~design_feature, ~structure, ~outcome, ~direction,
    "ex01","POOL","Seawall","Richness","positive",
    "ex02","POOL","Revetment","Abundance","positive",
    "ex03","CREV","Seawall","Richness","positive",
    "ex04","CREV","Breakwater","Abundance","mixed",
    "ex05","TEXT","Seawall","Settlement","mixed",
    "ex06","TEXT","Artificial reef","Richness","positive",
    "ex07","MAT","Seawall","Richness","mixed",
    "ex08","SHADE","Seawall","Thermal refuge","positive",
    "ex09","LEDGE","Pier","Abundance","neutral",
    "ex10","BIO","Seawall","Diversity","positive"
  )
}

# --- Evidence map: how many studies test each feature × structure? ----------
heat <- ev %>% count(design_feature, structure)
p_map <- ggplot(heat, aes(structure, design_feature, fill = n)) +
  geom_tile(colour = "white") +
  geom_text(aes(label = n), size = 4) +
  scale_fill_gradient(low = "#deebf7", high = "#08519c") +
  labs(x = NULL, y = NULL, fill = "Studies",
       title = "Evidence map: design feature × structure type") +
  theme_minimal(base_size = 12) +
  theme(axis.text.x = element_text(angle = 30, hjust = 1))
ggsave(file.path(FIG_DIR, "fig_evidence_map.png"), p_map,
       width = 7, height = 5, dpi = 300)

# --- Harvest plot: direction of effect by design feature --------------------
dir_levels <- c("positive", "mixed", "neutral", "negative")
harv <- ev %>%
  mutate(direction = factor(direction, levels = dir_levels)) %>%
  count(design_feature, direction)
p_harv <- ggplot(harv, aes(design_feature, n, fill = direction)) +
  geom_col(position = "stack") +
  coord_flip() +
  scale_fill_manual(values = c(positive = "#1b7837", mixed = "#fdae61",
                               neutral = "grey70", negative = "#d73027"),
                    drop = FALSE) +
  labs(x = NULL, y = "Number of studies", fill = "Effect direction",
       title = "Direction-of-effect synthesis (harvest plot)") +
  theme_minimal(base_size = 12)
ggsave(file.path(FIG_DIR, "fig_harvest_plot.png"), p_harv,
       width = 7, height = 5, dpi = 300)

cat("\n✅ Evidence-map figures written to 3_Analysis/figures/.\n",
    "Fill my-evidence-coding.csv with your coded studies, then rerun.\n")
