# 📈 About the analysis

> **Big reassurance first:** this is the part you do **with me**. You do **not** need to know how to code. The scripts are already written and tested — I'll run them with you, and you read what the charts say. Your job is to *understand and explain* the results, not to write code from scratch.

*(First time? Make sure you've done [SETUP-your-tools.md](../SETUP-your-tools.md) so VS Code and R are installed.)*

---

## ▶️ How to run it (with me, in VS Code)

1. In VS Code, open this folder (**File → Open Folder…** → choose `marine-biodiversity-architecture`).
2. Open `R/00_setup.R`. Click in the editor, then press **Cmd+Shift+S** *(or select all the lines and press **Cmd+Enter**)* to run it. An R console opens on the side.
3. Do the same for the others **in number order**: `01`, `02`, `03`, `04`.
4. Charts pop out into the **`figures/`** folder. Done!

The very first time, `00_setup.R` installs some R tools — that can take a few minutes. After that it's quick.

---

## 📜 What each script does (plain English)

| Script | What it does |
|---|---|
| `00_setup.R` | Gets everything ready. **Always run this first.** |
| `01_explore-seawall-data.R` | Opens the seawall data and shows what's inside. |
| `02_seawall-results.R` | **Your main result:** charts of complex vs flat panels, and whether height on the wall matters. |
| `03_global-results.R` | Crunches the 545 worldwide numbers into a summary chart. |
| `04_evidence-map.R` | Builds your **evidence map** from the papers you coded. |

---

## 🖼️ The charts you'll get (already made — look in `figures/`)

- **`fig_dryad_richness_by_panel_x_height.png`** — do complex panels have more species? At which heights?
- **`fig_dryad_functional_groups.png`** — which *kinds* of life benefit (seaweed, shellfish, crawly things)?
- **`fig_meta_moderators.png`** — the worldwide picture: which structure types help most.
- **`fig_meta_funnel.png`** — a check on whether the worldwide evidence is trustworthy.
- **`fig_evidence_map.png`** + **`fig_harvest_plot.png`** — your summary of the papers: which design ideas have the most support, and whether they usually help.

For each chart you use, write one plain sentence: *"This shows that…"*. Those sentences become your Results section.

---

## 🗂️ The two spreadsheets in this folder

- **`design-features-list.csv`** — your **menu of design ideas** with codes (POOL, CREV, TEXT, SHADE, etc.). This is your reference — read it, don't change it. Each row = one design idea, why animals like it, and how an architect would build it.
- **`my-evidence-coding.csv`** — where **you** record, for each paper: which design idea it tested, and whether sea life went up / mixed / down. There are 4 example rows showing the format — add your own below them. Script `04` turns this into your evidence-map chart.
