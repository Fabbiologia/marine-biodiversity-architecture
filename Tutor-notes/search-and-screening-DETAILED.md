# Search, screening & Zotero — the transparent-method toolkit

Everything a reviewer needs to believe the synthesis is reproducible. Log as you go in [paper-tracker.csv](../1_Read-papers/paper-tracker.csv).

## 1. Zotero setup (30 min, Session 1)
1. Install **Zotero** + the **browser connector**.
2. Create a group/collection: `marine-biodiversity-architecture`, with sub-collections: `0_to-screen`, `1_included`, `2_excluded`, `3_background`.
3. Import the [seed bibliography](seed-bibliography-FULL.md) via **Add Item → Add by Identifier** (paste each DOI). Verify metadata.
4. Use **tags** for the design codes (POOL, CREV, TEXT, …) so you can filter by feature.
5. Set the citation style to the **target journal** (e.g. *Ecological Engineering* / Elsevier-Harvard) for one-click reference lists.

## 2. The three search strings (run all; record hits per string)

**Core (eco-engineering × structure × biodiversity):**
```
("marine eco-engineering" OR "greening grey infrastructure" OR "nature-inclusive design" OR "ecological engineering")
AND (seawall OR breakwater OR revetment OR groyne OR pier OR pontoon OR "artificial reef" OR "offshore wind")
AND (biodiversity OR "species richness" OR abundance OR biomass OR "functional diversity")
```

**Design-feature (captures architecture-relevant terms):**
```
("living seawalls" OR "habitat panels" OR "artificial rock pools" OR "topographic complexity" OR texture OR crevice OR groove OR pit)
AND (marine OR coastal)
AND (biodiversity OR ecology)
```

**Architecture/design (the bridge):**
```
("nature-inclusive design" OR "eco-engineering" OR "ecological design")
AND ("marine infrastructure" OR "coastal infrastructure" OR seawall OR breakwater)
AND (design OR architecture OR "built environment")
```

**Where to search:** Google Scholar (always works), + Scopus / Web of Science if the university has access. Cap at the first 150–250 hits per string. **Snowball heavily** from Strain 2018, Morris 2020, Firth 2024 — most efficient route for 8 weeks.

## 3. Eligibility (PECO) — apply consistently
**Include if ALL of:**
| Criterion | Include |
|---|---|
| Environment | marine / intertidal / coastal / estuarine / offshore |
| Object | hard infrastructure or artificial structure |
| Intervention | a design feature: texture, crevice, pool, ledge, material, module, panel, reef form |
| Comparator | unmodified/flat/control structure, natural reference habitat, or before/after |
| Outcome | richness, abundance, biomass, diversity, assemblage, functional group |
| Type | empirical study, meta-analysis, systematic review, or open dataset |

**Exclude if:**
| Exclude | Reason |
|---|---|
| Pure coral gardening with no infrastructure design | too broad |
| Seagrass / mangrove / saltmarsh restoration only | not architectural |
| Engineering-only, no biodiversity outcome | can't answer the question |
| Opinion/editorial | cite in intro only, not as evidence |
| Aquarium/lab-only | unless clearly testing a transferable design feature |

## 4. Two-stage screening
- **Title/abstract:** include / **maybe** / exclude. When unsure → maybe (decide at full text). Target ≥25 full texts.
- **Full text:** require a comparator or before/after design. Target 15–25 included. Record the *reason* for every exclusion (needed for PRISMA).

## 5. PRISMA-style flow diagram (numbers to track)
```
Records identified (by string + snowballing)        n = ___
   → after de-duplication                           n = ___
Title/abstract screened                             n = ___
   → excluded                                       n = ___
Full texts assessed                                 n = ___
   → excluded (with reasons)                        n = ___
Studies included in evidence map                    n = ___
   → with extractable quantitative data             n = ___
```
Draw it with the **`PRISMA2020` R package**, the [PRISMA 2020 template](https://www.prisma-statement.org/), or draw.io. This becomes Figure 1.

## 6. Reliability (cheap credibility win)
Have a second person (me, your tutor) **double-screen a 10–20% random sample** of titles, and **double-code** ~3 included papers with the coding dictionary. Report agreement in Methods. Reviewers love this and it costs an hour.
