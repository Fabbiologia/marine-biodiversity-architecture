# Publication strategy — how this becomes a real, publishable paper

> Read this first. It is the difference between "a nice student review" and "something a journal will take."

## 1. The problem with the obvious version

The obvious project is *"a review of marine eco-engineering."* That version is **hard to publish**, for three reasons:

1. **It already exists, repeatedly.** Strain et al. (2018) meta-analysed 109 studies; Lemasson et al. (2024) synthesised 555 effect sizes; Morris et al. (2020) produced a design catalogue; Firth et al. (2024) reviewed the whole field; and a **full systematic-review protocol for "greening grey infrastructure" was registered in 2026** (Environmental Evidence). A student rapid review covering the same ground adds nothing a reviewer hasn't already seen.
2. **A full systematic review is out of scope** for 8 sessions — and would now duplicate the registered protocol.
3. **Reviews without a new result or a new lens get desk-rejected** by the better journals (e.g. *J. Environmental Management* explicitly discourages them).

So we do **not** write "a review." We write **original research with a conceptual + quantitative contribution.**

## 2. The publishable gap we *can* own

Ecologists have measured *which interventions work*. **Almost nobody has translated that evidence into a design language an architect or coastal engineer can actually specify from.** That translation — done rigorously, tied to effect sizes, and validated on data — is the gap.

> **Our one-sentence contribution:**
> *We convert the marine eco-engineering evidence base into a transferable architectural design typology, and quantify the support for each design feature using a global effect-size database and a worked open-data case study.*

Three things make that genuinely novel and defensible:

- **A) The typology is the artefact.** A compact, mechanism-linked set of design features (POOL, CREV, TEXT, SHADE, MAT, LEDGE, BIO, ARR, LIGHT) that maps ecological outcomes onto *specifiable design moves* — section profile, surface finish, void hierarchy, material spec, modular layout. No existing paper presents the evidence in a form an architect can design from. This is the bridge, and it is hers.
- **B) We re-ask an old database a new question.** The Lemasson et al. (2024) dataset gives us **555 already-computed Hedges' *g* effect sizes** with standard errors and moderators. We do not have to extract effect sizes from PDFs (the step that kills student meta-analyses). We **reproduce their headline result, then add our own moderator analysis** framed by structure/design attributes. That is a legitimate secondary analysis with a new question.
- **C) We anchor it in a worked case study.** The Vozzo et al. (2025) Dryad dataset lets us run a clean, reproducible reanalysis of *complex vs flat seawall panels across tidal elevation* — the single strongest "design feature → biodiversity" story, with open data and code.

## 3. The three-part spine (this is the paper)

| Part | What it is | Data | Risk | Why a reviewer likes it |
|---|---|---|---|---|
| **I. Evidence map + design typology** | Rapid, transparent synthesis of ~20–30 nearshore eco-engineering studies, coded by our design typology | Literature (seed list provided) | Low | Novel framework; the conceptual contribution |
| **II. Global quantitative test** | Reproduce Lemasson 2024 overall effect, then a **new moderator analysis** (structure form / comparison type / outcome) under a design lens | `global-study/SF2` (555 effect sizes) | Low–med | Real meta-analysis, real numbers, reproducible |
| **III. Worked case study** | Reanalysis of eco-engineered seawall panels: complex vs flat × tidal elevation × functional group | `seawall-study` | Low | Clean, open, design-relevant result |

The **Discussion** then fuses I+II+III into **5–7 evidence-ranked design principles** — the practical payload.

**Crucial framing point:** Parts II and III are honest about scale. Lemasson is *offshore/subtidal* hard structures (reefs, wrecks, oil & gas, wind) — the architecture link is at the scale of *whole-structure form and material legacy*. Part III is *nearshore/intertidal* — the architecture link is at the scale of *surface and section*. Presenting both scales **is the point**: design operates from city-block to millimetre, and the evidence does too. Say this explicitly; don't hide it.

## 4. What "publishable" requires us to actually do

A reviewer will accept this if, and only if:

- [ ] The **typology is operationalised** — each code has a definition, a mechanism, and a worked example, so coding is reproducible (see [coding dictionary](../3_Analysis/design-features-list.csv)).
- [ ] The **search and screening are transparent** — search strings, inclusion/exclusion, a PRISMA-style flow diagram, and a screening log (provided).
- [ ] The **meta-analysis is correct** — multilevel random-effects model (effect sizes nested in studies), heterogeneity reported (I²/Q), publication-bias check (funnel/Egger). We mirror Lemasson's own `metafor::rma.mv` method exactly, then extend it.
- [ ] The **case study uses appropriate stats** — not just bar charts: a model for richness/abundance with `panel_type × height`, with uncertainty. Descriptive plots are the fallback, not the goal.
- [ ] **Limitations are stated like an adult** — context-dependence, taxon-specificity, the greenwashing risk, and the firm line that *eco-engineering improves unavoidable infrastructure; it does not justify new coastal development or replace natural-habitat protection.*
- [ ] **Everything is reproducible** — open datasets (already here), shared R scripts, a data/code availability statement.

## 5. Target journals (ranked, with the version of the paper each wants)

| Rank | Journal | Wants this version | Make sure it has | Realism |
|---|---|---|---|---|
| 1 | **Ecological Engineering** | Quantitative design-mechanism paper (typology + meta-analysis + case study) | Strong engineering/design mechanism, real numbers | **Best primary target.** Exactly its remit. |
| 2 | **Urban Ecosystems** | Coastal-city infrastructure biodiversity + design framework | Explicit urban/waterfront framing | Strong; good architecture–ecology balance |
| 3 | **Frontiers in Marine Science** (Marine Conservation & Sustainability) | Original research / synthesis with conservation payload | Clear marine-science contribution; tolerate APC | Strong if Parts II+III are solid |
| 4 | **Journal of Environmental Management** | A *decision framework* for greening grey infrastructure | Genuine novelty + management relevance | Medium-high; raise the framework, not the review |
| 5 | **Ocean & Coastal Management** | Policy/design-management framing | Governance & implementation angle | Medium; good fallback |
| — | **Buildings & Cities** / design-research journal | If it tilts architectural/theoretical | Built-environment framing dominates | Backup if the design contribution outgrows the ecology |

**Recommendation:** aim the writing at **Ecological Engineering** from the start (it rewards exactly our structure), with **Urban Ecosystems** as the fallback. Decide finally in Session 7 once we see how strong Parts II/III are.

## 6. The honest risk register

| Risk | Likelihood | Mitigation (already built in) |
|---|---|---|
| Not enough comparable effect sizes to extract from literature | High | **We don't rely on extraction.** Part II uses Lemasson's *pre-computed* 555 effect sizes. |
| Meta-analysis done wrong (pseudo-replication) | Med | Use multilevel `rma.mv` with `~1|StudyID/ESID` — mirrors the source paper's own method. |
| "It's just a review" desk reject | Med | Lead with the typology + new moderator question + case study. Never call it a review in the title. |
| Scope creep into all marine restoration | Med | Protocol bounds it to hard infrastructure. Hold the line. |
| Overclaiming / greenwashing critique | Low–med | A dedicated limitations subsection makes the responsible-design argument explicit. |
| Student can't do R meta-analysis | Med | Scripts are written and runnable; case study has a no-modelling descriptive fallback. |

## 7. Minimum publishable unit vs stretch

- **Minimum publishable unit (we can guarantee):** typology + transparent evidence map + **full Dryad case-study reanalysis** with proper stats + design principles. This alone is a coherent short paper.
- **Strong version (target):** the above **+ the Lemasson reproduction and new moderator analysis** (Part II).
- **Stretch (only if time):** extract a small set of *nearshore* lnRR effect sizes from the reviewed literature for a forest plot specific to intertidal design features.

If we hit the strong version, this is genuinely submittable — likely with a short post-tutorial polishing pass.
