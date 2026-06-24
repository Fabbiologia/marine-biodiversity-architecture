# 🧰 Setup — your tools (do this once)

We do the **whole project in one free app: VS Code.** Inside it you'll read, cite, run the analysis, write, and produce the final Word document. This page sets it all up. **We can do this together in our first session** — don't worry about getting it perfect alone.

There are 5 quick installs. Tick them off:

- [ ] 1. VS Code
- [ ] 2. Open the project folder (+ install the suggested extensions)
- [ ] 3. R (for the charts)
- [ ] 4. Pandoc (to make the Word document)
- [ ] 5. Zotero (for citations)

---

## 1. Install VS Code
Download from **<https://code.visualstudio.com/>** and install it like any app. Open it once so you know it's working.

## 2. Open the project folder
In VS Code: **File → Open Folder…** and choose the `marine-biodiversity-architecture` folder.

A little box will pop up in the corner saying *"This workspace has extension recommendations."* Click **Install All**. That adds the few helpers we need (R support, citation autocomplete, markdown tools, a PDF viewer). If it doesn't pop up, click the ⊞ Extensions icon on the left and install: *R*, *Pandoc Citer*, *Markdown All in One*.

## 3. Install R (this powers the charts)
1. Download R from **<https://cran.r-project.org/>** and install it.
2. Back in VS Code, open `3_Analysis/R/00_setup.R`. The R extension may ask to install a helper — say yes. *(If it mentions the `languageserver` package, let it install, or type `install.packages("languageserver")` in the R console.)*
3. The first time you run `00_setup.R`, it installs the analysis packages automatically (a few minutes). After that it's fast.

*(Optional, nicer console: you can install "radian" later — ask me. Not needed to start.)*

## 4. Install Pandoc (turns your writing into a Word file)
Download from **<https://pandoc.org/installing.html>** and install. That's the engine that "knits" your `manuscript.md` into a `.docx`. *(You already have Quarto too, which is a bonus — but Pandoc is what the one-click button uses.)*

## 5. Set up Zotero (for references)
1. Download Zotero from **<https://www.zotero.org/>** and make a free account.
2. **Accept my invite to our shared Zotero group** — that's where I'll put all the PDFs and files for you.
3. Install the **Better BibTeX** add-on (<https://retorque.re/zotero-better-bibtex/>). It gives each paper a tidy "citation key" and keeps your reference file up to date.
4. Your reading list is **already prepared** as `1_Read-papers/reading-list.bib`. That file is what your manuscript uses for citations — so we keep it in the folder.

---

## 🔁 The whole workflow (what you'll actually do in VS Code)

| Step | Where | What you do |
|---|---|---|
| **Read** | `1_Read-papers/` | Find papers, save them to Zotero, log them in `paper-tracker.csv` |
| **Cite** | anywhere you write | Type `@` → pick the paper → a citation drops in |
| **Analyse** | `3_Analysis/R/` | Run the scripts (with me) → charts appear in `figures/` |
| **Write** | `4_Write-the-paper/manuscript.md` | Fill in the template in plain text |
| **Publish** | one button | Make the Word document (see below) |

---

## ✍️ How to cite while you write
With the *Pandoc Citer* extension installed, just **type `@`** in `manuscript.md` and a list of your references pops up. Pick one — it inserts a citation key. Then:

| You type | It becomes |
|---|---|
| `[@Vozzo_2025]` | (Vozzo et al. 2025) |
| `@Vozzo_2025` | Vozzo et al. (2025) |
| `[@Bishop_2022; @Chee_2020]` | (Bishop et al. 2022; Chee et al. 2020) |

**You never type the reference list by hand** — it builds itself at the bottom of the paper when you make the Word document. ✨

---

## 📄 How to make the Word document (.docx)
1. Open `4_Write-the-paper/manuscript.md`.
2. Press **Cmd+Shift+B** *(or: menu **Terminal → Run Build Task…**)*.
3. Choose **"Make the Word document"**.
4. `manuscript.docx` appears in the `4_Write-the-paper/` folder, with your citations and full reference list. Open it in Word!

*(There's already an example `manuscript.docx` in there so you can see what the button produces.)*

**Before you submit to a journal:** match its exact citation style by downloading the journal's style file from <https://www.zotero.org/styles>, saving it in `4_Write-the-paper/`, and un-commenting the `csl:` line near the top of `manuscript.md`. Until then it uses a clean author–year style, which is fine for drafts. I'll help with this near the end.

---

## 🆘 If something doesn't work
- **R won't start / "term not found":** make sure R from step 3 finished installing, then close and reopen VS Code.
- **`@` doesn't suggest references:** check the *Pandoc Citer* extension is installed and that `1_Read-papers/reading-list.bib` exists.
- **The Word button says "pandoc not found":** finish step 4, then reopen VS Code.
- **Anything else:** screenshot it and send it to me — this stuff is fiddly the first time for *everyone*. 🙂
