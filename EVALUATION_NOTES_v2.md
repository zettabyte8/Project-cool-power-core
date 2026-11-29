# Cool Power Core: Evaluation Notes (Claude)

**Version:** v2 (file: `EVALUATION_NOTES_v2.md`). Each new version gets a new file name so the repo keeps a complete history.
**Last updated:** November 29, 2026
**Status:** PRELIMINARY. Based on the repository README only. No other repo file has been read yet.
**Nature of this document:** An AI-assisted desk review. It is not independent validation, not peer review, and not a substitute for measurement. Claude, Venice.ai, and Gemini are all language models; agreement between them is a consistency check, not evidence that the physics works.

---

## 1. What has and hasn't been reviewed

| Item | Status |
|---|---|
| Repository front page and README (v3.1, dated Nov 24, 2026) | Read |
| Names of roughly the first 100 files in the listing | Seen, not opened |
| Individual files, commit history, PDFs, spreadsheets, zips | Not read (the fetch tool refused those URLs) |
| Venice audit (`venice_ai_engineering_audit_v3.md`) | Not read |
| Oldest files / original prompted model / v1 to v8 | Not read |
| Core files v9 to v34 | Not read |

## 2. Plan for the rest of the review

1. Read the **oldest files first** (original prompt, first README, changelogs) to understand the starting model and its assumptions.
2. Move forward through versions v9 to v34, tracking every parameter that changes (parasitic load, break-even VOC level, efficiencies, radical yields).
3. For each change, record **why** it changed: new physics or measured data, versus a re-prompted assumption.
4. Read the Venice audit and the master comparison last, and check them against the traced assumptions.
5. Produce a final assessment of validity and net impact.

## 3. Preliminary observations (README v3.1 only)

### 3.1 Energy balance does not obviously close (needs checking)

Using the README's own numbers:

- Swept volume 39.27 cm³ at 50 Hz = 1.96 L/s = 117.8 L/min intake air
- At about 25 °C and 1 atm (about 24.45 L/mol): about 0.080 mol/s of air
- VOC at 140.6 ppmv (toluene-equivalent): about 1.1 × 10⁻⁵ mol/s
- Toluene heat of combustion is roughly 3.7 to 3.9 MJ/mol, so the chemical energy flow is **about 42 to 44 W**
- Stated parasitic load is 28.5 W, so break-even would require **roughly 65% conversion of chemical energy to electricity**. That is above what small engines typically achieve.
- The README lists preheat heat flows of 40.79 W (sensible) + 342.38 W (latent). These match the thermodynamics for 0.15 g/s of water (heating 25 to 90 °C, plus latent heat of vaporization), so the arithmetic is fine.
- **How to read the 342 W matters.** If it is latent heat recirculated within the loop (evaporate, then condense and give the heat back), it is not a net energy source and does not change the balance above. If it is new heat that must come from the exhaust, it is about 9 times the chemical energy available at the break-even VOC level, and the balance does not close.

**Open questions:** Is the latent heat recirculated within the loop or drawn from an outside source? What is the net heat the exhaust must supply after recovery, and where does it come from in the standalone air-scrubbing case? If external waste heat is needed, break-even should be defined with that input stated explicitly. These calculations assume intake conditions and that the VOC is the only fuel; the author may define inputs differently.

**Inputs supplied by the designer (not chosen by the AI):** the 90 °C preheat temperature and the original NTP energy step-up (later evaluated for replacement with a modified Slayer coil). Both directly set the modeled energy numbers.

### 3.2 Numbers are modeled, not measured

The README's headline figures (for example the 5.1× reduction in break-even VOC, from 722.4 ppmv to 140.6 ppmv, and the drop in parasitic draw from 49.0 W to 28.5 W) come from swapping a component in a model. No bench data is included. The bench test checklist exists, but results do not.

### 3.3 Plausible building blocks

Non-thermal plasma and cavitation for pollutant destruction, catalytic ozone quenching with MnO₂, waste-heat recovery, and free-piston linear alternators are all real technologies with literature behind them. The unproven part is the integrated, self-powering system.

### 3.4 Scope and dual-use

The file listing includes items outside air and water remediation (armor and an "Atmos Rifle," flight suits, a robot dog, game specifications, and cryptocurrency smart contracts). These need separate review for dual-use risk and for how they affect the credibility of the core claims. Any funding or token offering based on unmeasured performance claims carries risk for the people who put money in.

## 4. Recommended first bench test (when funding allows)

Test **one subsystem** with independent instrumentation, for example the plasma stage:

- Measure electrical input power directly (calibrated power meter, not a model)
- Measure inlet and outlet pollutant concentrations (for example toluene by PID or GC)
- Report destruction efficiency per joule, ozone at the outlet, and uncertainty

A single measured result from a university lab or independent testing partner will support funding applications far more than additional modeled documents.

## 5. How to continue in a new chat

Paste or upload this file, then say which files from the review plan (section 2) to do next. Re-upload files as needed, because earlier chats' file contents do not carry over. Add new findings to section 3 and update the status table in section 1. Save each revision as the next version (`EVALUATION_NOTES_v3.md`, and so on) and add an entry to the change log.

## 6. Change log

- **v1** (2026-11-29): Initial notes from README-only review (`EVALUATION_NOTES.md`). Superseded by v2.
- **v2** (2026-11-29): Corrected the preheat comparison, since the 342 W latent heat may be recirculated within the loop rather than a net energy source. Added the designer-supplied inputs (90 °C preheat, original NTP energy step-up). Added version numbering.
