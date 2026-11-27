# Revision log, 27 November 2026

Deck: `pkpd_organ_failure_v2.qmd` (rendered: `pkpd_organ_failure_v2.html`). Speaker notes: `speaker_notes.md`, `speaker_notes.pdf`, `speaker_notes.docx`. Bibliography additions: `refs_additions.bib`.

This log records (A) what was done for each of the 36 points in the external review, (B) what the Clinical Infectious Diseases exchange on ertapenem and protein binding added to the talk, (C) the verification status of the numbers, and (D) decisions that need your sign-off.

## Summary

- 24 numbered slides, 25.5 minutes on the notes' clock (3,300 spoken words at 130 words a minute, plus half a minute for the simulation builds). Previous claims and titles that the review identified as overstated are reworded; two numerical errors are corrected (MERCY endpoint; Right Dose, Right Now classification).
- Section 3 is rebuilt around the debate: a conditional binding model, a new slide of measured ertapenem half-lives with the three positions (IDSA 2026, Gandia et al., Heil and Justo), and an outcomes slide that sets Zusman 2015 against Jung 2026.
- Two additions that go beyond the review: a sensitivity analysis of the patient simulation using Bastida's published covariate model, and the no-loading-dose arm from Grensemann 2020, which isolates the effect of the loading dose.
- Not done: PDF export and a page-by-page visual check (point 32). Headless Chrome could not be run in this session, so the slides were not inspected in a browser. Title line counts and vertical fit were checked by measuring text with the deck font; that is an estimate, not a rendered check.

## Slide order and clock

| # | Slide | min | clock |
|---|---|---|---|
| 1 | Optimizing antimicrobial dosing in patients with kidney and liver dysfunction | 0.5 | 0:30 |
| 2 | Three fundamental aspects of antibiotic dosing in patients with renal or hepatic dysfunction are changing | 0.75 | 1:15 |
| 3 | 1 · Secure early effective exposure, then reassess maintenance dosing | 0.1 | 1:21 |
| 4 | A patient: septic shock, cirrhosis, creatinine 2.1 mg/dL | 0.5 | 1:51 |
| 5 | A dose fixed on the admission creatinine falls below the selected MIC as her kidneys recover (simulation) | 3 | 4:51 |
| 6 | In one clinical database of hospitalised infections, 57% of admission AKI resolved within 48 hours | 1 | 5:51 |
| 7 | At CrCl 30–50 mL/min, reduced β-lactam doses went with lower cure: a signal of underexposure, not proof | 1.25 | 7:06 |
| 8 | Simulation: a loading dose and extended infusion narrow the gap; escalation follows measured clearance | 1.25 | 8:21 |
| 9 | Prolonged infusion after a loading dose: lower mortality in pooled trials, not significant in the two largest | 1 | 9:21 |
| 10 | In liver failure on CVVHD, a loading dose lifts day-1 attainment of a stringent meropenem target (simulation) | 1 | 10:21 |
| 11 | Overexposure carries its own harm: in a cefepime TDM cohort, neurotoxicity tracked the trough | 1 | 11:21 |
| 12 | 2 · Estimates mislead: measure where you can | 0.1 | 11:27 |
| 13 | Similar group means can conceal large individual errors: creatinine equations in ICU patients | 1 | 12:27 |
| 14 | About four in ten ICU patients in pooled studies have augmented renal clearance; it predicts low β-lactam troughs | 1 | 13:27 |
| 15 | In cirrhosis with measured GFR below 60, equations read high by 10 to 22 mL/min/1.73 m² on average | 1 | 14:27 |
| 16 | Randomised trials of TDM and model-informed dosing: inconsistent exposure gains, no proven clinical benefit | 1.5 | 15:57 |
| 17 | During renal replacement therapy (RRT), urine output and RRT intensity set the dose | 1.25 | 17:12 |
| 18 | On CRRT the delivered effluent rate helps set the dose; residual kidney function still counts | 1.5 | 18:42 |
| 19 | 3 · Protein binding is not a constant | 0.25 | 18:57 |
| 20 | If only binding changes, unbound exposure is preserved; the trough depends on what else changes (model) | 1.75 | 20:42 |
| 21 | Measured ertapenem half-life in ICU patients is no shorter than in volunteers: the case against it is contested | 1.5 | 22:12 |
| 22 | Cohorts link low albumin to worse outcomes; the largest carbapenem comparison found no drug-specific effect | 1.5 | 23:42 |
| 23 | Load appropriately, optimise the maintenance infusion, and reassess clearance and exposure from day 1 | 1.5 | 25:12 |
| 24 | Three fundamental aspects of antibiotic dosing in patients with renal or hepatic dysfunction are changing | 0.25 | 25:27 |

Backup section (not numbered): CRRT bedside points; TDM/MIPD workflow; emerging GFR methods; unbound-drug illustration; ICU unbound-fraction ranges; binding-only model across dosing intervals (new); simulation sensitivity to the published clearance model (new); hepatic adjustment table; caspofungin; albumin correction; infusion mode by clearance.

## A. The 36 review points

| # | Review point | Action |
|---|---|---|
| 1 | Replace "infection first, toxicity later" | Agenda, section 1 divider and closing slide now read "Secure early effective exposure, then reassess maintenance dosing frequently". Spoken text states that toxicity matters from the first dose. The section icon was not redrawn (see D). |
| 2 | Remove the universal 48-hour unreduced-dose rule | Removed from titles, notes and the final figure. Horstink 2025 kept as the statement of uncertainty. |
| 3 | Urine output triggers reassessment, does not select the dose | Simulation, load-and-infusion and pathway slides reworded; the patient strip says escalation followed a measured clearance of 160 mL/min. |
| 4 | Justify the label dose | Patient is now 82 kg; Cockcroft-Gault 38 mL/min at admission (40 at hour 24, as on the simulation frames); label band 26-50 mL/min gives 1 g q12h; notes state that her simulated underlying clearance is 20 mL/min, for which the label gives 500 mg q12h. Label cited (FDA, NDA 050706, revised May 2025). `26_aki_recovery_animation.R` previously computed Cockcroft-Gault for a 70 kg man; corrected. |
| 5 | Label the simulation as an adapted model; test the published model | Footer now reads "Selected parameters from Bastida 2020; clearance relationship and kidney-recovery trajectory specified by the presenter". New sensitivity analysis (`32_bastida_model_sensitivity.R`, `figures/bastida_model_sensitivity.png`): with the published power model, hours below the MIC fall from 7.9/12.7 to 5.9/9.8 on the table dose, and a loading dose with 1 g q8h by extended infusion stays above the MIC in all three kidneys. The slide title no longer says "she needs 2 g". |
| 6 | Speak the simulation caveats | The suggested sentence opens the simulation slide; "under-dosed" replaced by "below the selected MIC" in titles, notes and figure labels. |
| 7 | One simulated trough does not establish safety | "Cheap" removed; 45 mg/L described as a proposed threshold throughout. |
| 8 | Restrict the 57% statistic | Title: "In one clinical database of hospitalised infections, 57% of admission AKI resolved within 48 hours"; the sentence "not the expected rate for our patient" is spoken. |
| 9 | Reframe the registration-trial slide | Title ends "a signal of underexposure, not proof"; spoken conclusion is the reviewer's wording; the label's instruction to monitor creatinine clearance at least daily is quoted (confirmed in the ceftolozane/tazobactam label). |
| 10 | Aldardeer: not immortal-time bias | Notes rewritten: 48-hour survivors, deaths and RRT starts within 48 h excluded, within versus after 24 h, early group sicker. |
| 11 | MERCY row mislabelled | Forest plot now shows 90-day mortality, RR 1.00 (0.83-1.21); the composite (0.96) and 28-day mortality (0.92) are in the notes. |
| 12 | Statistical framing of the infusion evidence | BLING III shown with the primary OR 0.91 (0.81-1.01) and the prespecified adjusted OR 0.89 (0.79-0.99); clinical cure spoken; each row labelled RR or OR; credible interval marked. |
| 13 | Inset does not explain the trials | Inset removed from the main slide; backup retitled "in these simulations" and described as one possible pharmacokinetic explanation. |
| 14 | State the stringent target on the ACLF slide | Title and figure state the target. Two departures from the review, both from the paper: the day-1 target is 95% (not 100%) of the time above 8 mg/L, and the paper did simulate the 4-hour infusion without a loading dose (30% in ACLF against 94% with the load), so the load's contribution can be shown. Figure redrawn with that arm (`figures/aclf_day1_pta.png`). |
| 15 | Cefepime: no safe period | Title names the TDM cohort; thresholds described as limits of that cohort; "a quarter of cases start within two days"; closing instruction is the reviewer's. |
| 16 | Creatinine clearance, GFR and drug clearance | Baptista title replaced as suggested; spoken text separates the three; cirrhosis title in mL/min/1.73 m², "on average", with "not a correction to subtract from your patient's result". |
| 17 | Qualify ARC prevalence and cystatin C | ARC title: "in pooled studies"; heterogeneity spoken. Cystatin C presented as complementary with non-GFR determinants; Barreto exclusions (stage 2 or worse AKI, RRT, ECMO) added. |
| 18 | Separate estimates from measured GFR; move to backup | Table rows labelled "filtration-marker estimate" or "measured GFR"; slide moved to backup. |
| 19 | High concentration is not demonstrated harm | RRT notes: 179 SMARRT plus 121 from similar studies; 1.3% low, 18.5% above 20 mg/L ("more than the target needs"), 1.5% above 45 mg/L; nomogram unproven for outcomes. |
| 20 | Effluent rate does not replace creatinine clearance | Title: "On CRRT the delivered effluent rate helps set the dose; residual kidney function still counts". The "does not have kidney failure" sentence removed. |
| 21 | Aztreonam-avibactam table | Band-specific loading doses stated; rounding up in the 2-3 L/h gap labelled as a pragmatic suggestion; product information dated (EMA file of 5 Nov 2026; its revision-date field is blank). |
| 22 | "Re-dose" becomes "recalculate" | Main slide, backup bullets and notes. |
| 23 | Right Dose, Right Now is not a β-lactam TDM trial | Slide renamed as suggested; figure labels each intervention; β-lactam rows for that trial (meropenem 63% vs 80%, ceftriaxone 95% vs 97%) shown beside ciprofloxacin. |
| 24 | DOLPHIN details | Notes corrected: unbound concentrations measured for ceftriaxone and flucloxacillin; first sample within 36 h; day 3 is the reassessment; MIPD 59.5% vs standard 60.4%; interpretation sentence as suggested. |
| 25 | Binding mechanism as a conditional model | Title, footer and spoken text separate the algebra (unbound AUC preserved if unbound clearance is unchanged) from the assumption (half-life). Right-hand panel replaced by four scenarios (see B). |
| 26 | Continuous-infusion conclusion | Moved to a backup slide labelled binding-only model, theoretical. |
| 27 | Ceftriaxone 2 g is not a proven correction | Removed from the pathway; Ackerman subgroup described as inconclusive (n = 54, P = 0.078); Arensman Hannan counterpoint in notes. |
| 28 | "No outcome study measured unbound drug" | Replaced by the narrower claim; Moser 2021 described accurately (association lost after adjustment; neurotoxicity signal). |
| 29 | Outcomes slide less persuasive | Three studies with design and endpoint beside each; cefazolin no longer called low-binding (about 74-86% bound). |
| 30 | IDSA 2026 | Cited in place of the 2024 guidance; ESBL-E context stated. |
| 31 | Caspofungin backup | Retitled "contested"; Gustot 2018 added as a label-versus-PK discrepancy. |
| 32 | Repair the export | Not completed here (see Summary). Titles shortened so each fits two lines at the deck's heading size; long footers shortened. Export instructions in D. |
| 33 | Synchronise notes, order and backups | Notes regenerated from the deck; 24 numbered slides in both; uncounted slides moved after the closing slide; transitions rewritten for the new order. |
| 34 | Title | Main title kept; a subtitle line "β-lactam dosing in critically ill adults as the worked example" added to the title slide (see D). |
| 35 | Density | GFR survey to backup; forest plot alone on its slide; outcomes reduced to three studies; footers shortened; "simulation" in the title of every simulated slide. |
| 36 | Final slide as a reassessed pathway | Timeline replaced by a three-step pathway with a daily loop (`figures/dosing_timeline.png`); patient strip marked "one simulated regimen, not a protocol". |

## B. The ertapenem and protein-binding exchange

Sources: Gandia et al. (Clin Infect Dis 2026, ciag757), Heil and Justo (ciag758), the IDSA 2026 guidance (ciag481, question 1.3), and Jung et al. 2026.

1. The guidance prefers meropenem or imipenem over ertapenem for ESBL-E infection in critically ill or hypoalbuminaemic patients, giving as the reason a higher unbound fraction, enhanced clearance and a shortened half-life.
2. Gandia et al. show from the cited studies that measured ertapenem half-life in ICU patients is about 4 to 5 h, as in volunteers, for total and for unbound drug. Their argument: total clearance rises with the unbound fraction, elimination of unbound drug does not; optimise (12-hourly dosing, unbound TDM) and do not exclude.
3. Heil and Justo concede that the sentence was an oversimplification. Half-life depends on volume and clearance; both change in critical illness; albumin's effect cannot be isolated. The recommendation stands as caution with imperfect data.
4. Consequence for this talk: the earlier section-3 claim, that low albumin shortens the half-life and "the trough pays for it", described a binding-only scenario that measured data do not support (predicted 2.7 h; measured 4.2 to 5.7 h).

What was built from it:

- Binding slide (`figures/binding_trough_mechanism.png`): the left panel keeps the binding-only scenario, now labelled as such. The right panel adds one change at a time to low albumin. Unbound troughs for 1 g q24h and 500 mg q12h: normal albumin 0.10 and 0.47 mg/L; low albumin alone 0.02 and 0.23; with expanded volume 0.15 and 0.54 (half-life 4.5 h); with clearance halved 0.45 and 1.29; with clearance x 1.5, 0.001 and 0.05. Twelve-hourly dosing raises the trough in every scenario.
- New slide (`figures/ertapenem_halflife_debate.png`): measured half-lives as tabulated by Gandia et al., with the binding-only prediction marked, and the three positions.
- Outcomes slide (`figures/hypoalbuminaemia_outcomes.png`): Zusman 2015 (OR 4.6 vs 1.2) beside Jung 2026 (n = 573; interaction aHR 0.93, 0.20-4.23, P = 0.92), and Ackerman 2020.
- Backup (`figures/binding_trough_regimens.png`): the binding-only model across five dosing intervals.
- Evidence table updated: `hypoalbuminaemia_outcomes_evidence_table.md`.
- Third agenda line changed to "Protein binding is not a constant; total concentrations can mislead".

Caveats kept in the notes: the pharmacokinetic studies have 6, 8 and 17 patients; two of the three still found low late-interval unbound concentrations in some patients; Jung 2026 is retrospective with wide intervals and a third of patients in ICU.

## C. Verification status

Checked against full text or the label this session (by me for the two letters, by two verification sub-agents for the rest; their declared gaps are listed below): MERCY, BLING III, Aldardeer 2024, Right Dose Right Now, DOLPHIN, Grensemann 2020, Roberts 2025, Barreto 2025 (author manuscript), Jung 2026, Gandia 2026, Heil and Justo 2026, Pletz 2004, Moser 2021, Ackerman 2020, Arensman Hannan 2024, Lodise 2026, Du 2026, the meropenem, cefiderocol and ceftolozane/tazobactam US labels, and the aztreonam-avibactam EU product information.

Not verified at full-text level:

- Bastida 2020 covariate equation: reconstructed from excerpts of the publisher's page (full text not accessible). The sensitivity analysis depends on it. Check the equation against the PDF before showing the backup slide.
- Brink 2009 half-lives: not checked in the original; they rest on Gandia's Table 1. Liebchen 2014 and Burkhardt 2007 half-lives matched text fragments of the originals only.
- Abstract only: Zusman 2015, Gustot 2018, Shah 2025, Boschung-Pasquier 2020.
- IDSA 2026 guidance read on the IDSA website, not the journal page; Surviving Sepsis 2026 read in the Intensive Care Medicine co-publication.
- Cefazolin binding (74-86%) from published tabulations; three US labels searched contained no binding statement.

## D. For your decision

1. Title. The review suggested renaming the talk. The invited title is kept and a subtitle added; delete the subtitle line or rename if you prefer.
2. Third claim. "…and the trough pays for it" was removed because the measured half-lives contradict it as a general statement.
3. Section 1 icon. `infection-first-icon.png` still depicts the old slogan and could not be regenerated here.
4. The 2 g q8h escalation in the patient strip holds under your clearance relationship and not under the published one. The strip says "one simulated regimen, not a protocol"; consider changing the strip if you adopt the published model.
5. ACLF slide: the 95% day-1 target and the no-loading-dose arm differ from what the reviewer wrote; both come from the paper.
6. Fonts. Figures were re-rendered with Noto Sans through `00_run_figure.R` because the sandbox could not read your installed fonts; rendering on your machine without the wrapper gives your default sans font. The HTML embeds the Jost typeface.
7. PDF export. Open the HTML in Chrome, append `?print-pdf` to the address, print with paper size set to the slide size (landscape, margins none, background graphics on), then inspect each page. Alternatively `npx decktape reveal pkpd_organ_failure_v2.html deck.pdf --size 1050x700`. The six-build simulation is one slide with fragments; add `pdf-separate-fragments: true` under `revealjs:` if each build should be a page.
