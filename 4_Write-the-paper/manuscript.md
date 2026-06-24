---
title: "From Grey to Living Infrastructure: an evidence-based architectural design typology for marine biodiversity enhancement on coastal structures"
author:
  - "Aubree Burmeister^1^"
  - "Fabio Favoretto^2^"
date: "2026"
affiliations: 
  - ^1^ = [your school/college]; 
  - ^2^ = Center for Marine Biology and Conservation Science, University of Plymouth
abstract: |
  *[Write this LAST — about 200 words. Summarise: the problem, what you did,
  the two datasets, your main findings, and the design implications.]*
keywords: "eco-engineering; greening grey infrastructure; seawalls; habitat complexity; biodiversity; nature-inclusive design"
bibliography: ../1_Read-papers/reading-list.bib
link-citations: true
# csl: ecological-solutions-and-evidence.csl   # ← add the journal's style file before submitting (see how-to below)
---

<!-- =====================================================================
HOW TO USE THIS TEMPLATE  (delete this whole comment block before submitting)

• Write in plain text. Headings start with #. Leave a blank line between paragraphs.
• To CITE a paper: type @ and let the suggestion list pop up (Pandoc Citer reads
  your reading-list.bib). Examples:
      [@Strain_2017]              -> (Strain et al. 2017)
      @Vozzo_2025                 -> Vozzo et al. (2025)
      [@Bishop_2022; @Chee_2020]  -> (Bishop et al. 2022; Chee et al. 2020)
  The reference list at the end builds itself — you never type it by hand.
• To MAKE THE WORD DOCUMENT: press  Cmd+Shift+B  (Terminal ▸ Run Build Task)
  and pick "Make the Word document". It creates manuscript.docx in this folder.
• Replace every *[italic placeholder]* with your own writing.
• .
• Target journal: Ecological Solutions and Evidence (check its author guide and
  adjust section order / word limits if needed).
====================================================================== -->

# Introduction

<!-- ~700 words. Three moves: (1) the problem, (2) the opportunity, (3) your question. -->

Coastal cities are expanding, and natural shorelines are increasingly replaced by hard built structures such as seawalls, breakwaters and revetments [@Bugnot_2020]. These plain structures typically support less biodiversity than the natural habitats they replace [@Gittman_2016]. *[Add 2–3 sentences expanding the problem.]*

Eco-engineering — adding habitat features to built structures — offers a way to recover some of that lost biodiversity [@Strain_2017; @O_Shaughnessy_2019]. *[Explain the opportunity: we cannot stop building, but we can design better.]*

*[End the Introduction with your aim and questions.]* This paper (i) defines a transferable **architectural design typology** for marine infrastructure, (ii) tests it against a global database of published effect sizes [@Lemasson2024_zenodo_data], and (iii) applies it to a worked case study of eco-engineered seawall panels [@Vozzo2025_dryad_data].

# Materials and Methods

## Evidence synthesis and screening

*[Describe how you searched (databases, search phrases), and your include/exclude rules. Reference the screening record in your appendix. State clearly this is a rapid, transparent synthesis — not a full systematic review [@Allen_2026].]*

## Design-feature coding (the typology)

*[Explain your design codes — POOL, CREV, TEXT, SHADE, etc. — and how you assigned them to each study. This is your original contribution.]*

## Global meta-analysis

*[Reanalysis of @Lemasson2024_zenodo_data: 545 Hedges' g effect sizes, multilevel random-effects model (effect sizes nested within studies) in R using metafor. Reproduce the overall effect, then add your design-class moderator. See script `3_Analysis/R/03_global-results.R`.]*

## Case-study reanalysis

*[Reanalysis of @Vozzo2025_dryad_data: compare complex vs flat seawall panels across tidal elevation. See script `3_Analysis/R/02_seawall-results.R`.]*

# Results

## Evidence map

*[1–2 paragraphs describing which design features have been tested, on what structures, and whether effects are usually positive. Refer to Figure 1.]*

![**Figure 1.** Evidence map: number of studies testing each design feature across structure types.](../3_Analysis/figures/fig_evidence_map.png)

## Global effect of artificial structures

*[Report the overall Hedges' g, its confidence interval, heterogeneity (I²), and how the effect varied by structure type / your design class. Refer to Figure 2.]*

![**Figure 2.** Biodiversity effect of artificial marine structures by moderator (mean ± 95% CI).](../3_Analysis/figures/fig_meta_moderators.png)

## Case study: complex vs flat seawall panels

*[Report whether complex panels held more species, and whether it depended on tidal height. Refer to Figure 3.]*

![**Figure 3.** Species richness on complex vs flat seawall panels across tidal elevation (mean ± SE).](../3_Analysis/figures/fig_dryad_richness_by_panel_x_height.png)

# Discussion

*[~1,000 words. What do the three results, together, tell us? Connect back to the design typology.]*

## Design implications

*[Your 5–7 evidence-ranked design rules — the payload of the paper. For each: the rule, the evidence behind it, and the design move. See `design-feature-guide.md`.]*

## Limitations

*[Be honest: context-dependence, taxon-specificity, scale differences between the global (offshore) and case-study (intertidal) evidence. State firmly that eco-engineering improves *unavoidable* structures — it does not justify new coastal development or replace protection of natural habitat.]*

# Conclusions

*[4–6 sentences: the design rules and who should use them.]*

# Acknowledgements

*[Thank anyone who helped, and the researchers who shared their open data.]*

## Conflict of interest

The authors declare no conflict of interest.

## Author contributions

*[e.g., AB conceived the study, conducted the analysis and wrote the manuscript; [my name] supervised and edited.]*

## Data availability statement

This study reanalyses two openly available datasets: @Vozzo2025_dryad_data and @Lemasson2024_zenodo_data. Analysis code is available in the project repository (`3_Analysis/R/`).

# References

::: {#refs}
:::
