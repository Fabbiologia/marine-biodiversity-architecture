# 📊 About the data

Great news: **you don't have to collect any data yourself.** Two teams of scientists already did the hard work and shared their data publicly (for free, on purpose, so others can reuse it). Both are sitting in this folder, ready to go.

You won't open these spreadsheets by hand — the **R scripts in `3_Analysis/` read them for you**. But here's what's inside, so you know what you're working with.

---

## 🧱 Dataset 1 — `seawall-study/` (this is the fun one)

**What it is:** scientists in Sydney, Australia bolted special **habitat panels** onto a seawall and watched what moved in, compared to plain flat panels. They checked the low, middle, and high parts of the wall (the tide covers these for different amounts of time).

**The question it answers:** *Do the bumpy, pool-filled "complex" panels grow more sea life than flat ones — and does it matter how high up the wall they are?*

**The bits that matter** (inside the spreadsheet):
- `panel_type` → **`man`** = complex panel, **`con`** = flat control panel
- `height` → `low` / `mid` / `high` on the wall
- `Rich` → **how many different species** were found (this is the main thing we measure)

👉 This becomes the **charts in your paper that show your own finding.**

*(Credit: Vozzo et al. 2025. Citation is in `seawall-study/README.md`.)*

---

## 🌍 Dataset 2 — `global-study/` (the big-picture one)

**What it is:** scientists gathered results from **~110 studies around the world** about sea life on artificial structures (sunken ships, oil platforms, wind farms, artificial reefs). They already did the maths and produced **545 ready-to-use "effect sizes."**

**What's an "effect size"?** Just a number saying *how big a difference* the structure made to sea life, compared to natural seabed. Positive = more life; negative = less.

**The good part:** because they already calculated these numbers, you can ask **new questions** of their data without redoing years of work.

**The file you'll use:** `SF2_analysis_datasheet.xlsx` (the others are extras — ignore the `_extra-files-you-can-ignore` folder).

*(Credit: Lemasson et al. 2024. CC-BY licence — free to reuse with credit.)*

---

## 🙏 One rule: always credit the data

When scientists share data for free, the deal is you **cite them**. Both citations go in your paper's reference list and in a short "Data availability" note. I will help you format these — it's easy.
