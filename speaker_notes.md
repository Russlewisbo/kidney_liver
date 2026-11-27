# Speaker notes
Russell E. Lewis, Pharm.D., FCCP
2026-11-27

Generated from `pkpd_organ_failure_v2.qmd` by `29_speaker_notes.R`; edit
the notes in the deck and re-run the script, not this file. Slide
numbers match the deck’s on-screen counter. **Say** is the script to
read aloud; **Background and if asked** is reference material for
questions. The clock is the cumulative time at the end of each slide.

## Slide 1 · Optimizing antimicrobial dosing in patients with kidney and liver dysfunction

*about 0.5 min, clock 0:30 · section divider*

Thank you for the invitation. I am Russell Lewis, from the infectious
diseases group at the University of Padua.

One bedside question: what dose do you give when the kidneys or the
liver are failing? I will stay with the β-lactams in critically ill
adults, and I will say each time whether the evidence is a randomised
trial, a cohort, or my own simulation.

Timing guide: about 25 to 26 minutes at the pace in these notes (roughly
3,300 spoken words at 130 words a minute, with half a minute for the
clicks through the simulation), for a 30-minute slot. There are 24
numbered slides: 19 content slides, the title, three section dividers
and the closing slide. If you are running late, the slides to skip are
the cirrhosis GFR slide, the TDM trials slide and the CRRT effluent
slide, which saves about 4 minutes; say their titles and move on.
Everything cut from the longer version, the emerging-GFR survey and the
model sensitivity checks are in the backup section after the closing
slide.

## Slide 2 · Three fundamental aspects of antibiotic dosing in patients with renal or hepatic dysfunction are changing

*about 0.75 min, clock 1:15*

Three changes in how we dose, and each section of the talk defends one.

First: secure early effective exposure, then reassess maintenance dosing
frequently. Toxicity matters from the first dose too. What I will argue
against is cutting early exposure by reflex because of a creatinine that
lags.

Second: our estimates of organ function mislead. Measuring is the
rational answer, and I will be honest that it is not yet a proven one.

Third: protein binding is not a constant, so total concentrations can
mislead. What low albumin does to unbound exposure is being argued in
the journals this month.

These three images come back at the end.

#### Background and if asked

Mapping slide. The same three images return at the end, and each section
opens with its image. The first line replaces the earlier slogan “dose
for the infection first, toxicity avoidance later”: the defensible claim
is against reflex early reduction on a lagging creatinine, not that
toxicity can wait.

## Slide 3 <c2><b7> 1 · Secure early effective exposure, then reassess maintenance dosing

*about 0.1 min, clock 1:21 · section divider*

First claim: secure early effective exposure, then reassess.

## Slide 4 · A patient: septic shock, cirrhosis, creatinine 2.1 mg/dL

*about 0.5 min, clock 1:51*

One patient, and she stays with us to the end.

She is 58, 82 kilograms, alcohol-related cirrhosis, Child-Pugh B,
albumin 2.2. Septic shock from secondary peritonitis. Creatinine 2.1
against a baseline of 0.8, and no urine for six hours.

Meropenem is ordered. Cockcroft-Gault gives 38 mL/min, and for that band
the label proposes 1 gram every 12 hours. Who would sign that order?
Most of us, because the table says so.

#### Background and if asked

The estimate and the kidney are not the same number. Cockcroft-Gault for
a woman of 82 kg (actual weight, with ascites): (140 - 58) x 82 x 0.85 /
(72 x 2.1) = 38 mL/min. In the simulation that follows, her underlying
clearance at admission is 20 mL/min: the creatinine has not reached
steady state, so the equation overstates it. Label bands for
intra-abdominal infection (FDA label, revised May 2025): above 50
mL/min, 1 g q8h; 26-50, 1 g q12h; 10-25, 500 mg q12h; below 10, 500 mg
q24h. So a table given her true clearance would have halved the dose
again; the comparison in the simulation is with the dose the table gives
for the estimate a clinician actually has.

## Slide 5 · A dose fixed on the admission creatinine falls below the selected MIC as her kidneys recover (simulation)

*about 3 min, clock 4:51 · 6 clicks to build*

This is a simulation of that patient, not data, and it is a deliberately
challenging trajectory at an MIC of 2 mg/L. It shows why a fixed dose
can become the wrong dose; it does not tell you how often that happens.

\[Click through the first six builds.\] At hour 12 the table dose looks
perfect: the whole interval is above the MIC and she is still almost
anuric. Hour 24: her urine came back overnight and her measured
clearance is already about 117 mL/min. But the morning creatinine is
still 2.0, Cockcroft-Gault reads 40, and the table says keep going.
Nobody at the bedside is wrong. The number everyone is looking at
describes yesterday’s kidney.

From hour 24 to 36 she is above the MIC for half the interval; from 36
to 48, 44%. The creatinine only normalises on day 3, after those hours
below the MIC have happened.

\[Last build.\] But I chose that kidney. At the first dose you cannot
know which one she has, so here are three, one per row, with the table
dose in the red column and the ordinary unreduced dose, 1 gram every 8
hours, in the blue. Top row: the kidney never recovers. Both doses keep
her above the MIC; the standard dose gives troughs of about 17 mg/L
instead of 8. That is higher exposure, below the proposed toxicity
threshold in this simulation, which is not the same as proven safe.
Middle row: she recovers to her baseline, and the table dose leaves her
8 hours below the MIC. Bottom row: augmented clearance, 13 hours below
the MIC on the table dose, and 7 hours even on the standard dose. Hold
that last cell; we come back to it.

So which error you risk depends on a recovery you cannot predict at the
first dose. And the signal that arrives on time is the urine output, not
the creatinine. It does not give you the dose; it tells you to reassess
that day.

Transition: how often does the kidney recover?

#### Background and if asked

What happens to the patient we have just met, if nobody changes the
order. Three coupled models. Kidney: measured creatinine clearance rises
from 20 to 160 mL/min, most of it between hours 16 and 28 - the abrupt
return of urine output when septic shock reverses. That trajectory is
assumed, but the overshoot into augmented clearance is what happens in
about four of ten ICU patients, and the hyperdynamic circulation of
cirrhosis favours it. 160 is a deliberately modest plateau: it is just
above the usual threshold for augmented clearance, not an extreme.
Creatinine: one pool, but sized to this patient - 55 L, because
creatinine distributes in total body water and she has been resuscitated
and has ascites - with constant production set so that a clearance of
100 returns her stated baseline of 0.8 mg/dL, sampled once a day as in
practice. Meropenem: V 28.2 L from Bastida’s decompensated-cirrhosis
model, clearance 2.4 L/h non-renal plus 0.085 L/h per mL/min, calibrated
so CrCl 70 returns Bastida’s typical 8.35 L/h. Drug half-life falls from
4.8 h to 1.2 h.

Why the creatinine is late, in one sentence you can say aloud: the
plasma level can only approach its new steady state with a half-life of
distribution volume divided by clearance, which here is 11 hours while
the clearance is still 60 mL/min. It cannot fall faster than that no
matter how fast the kidney recovers, and it is slowest exactly when the
kidney is still worst - so it reports the recovery late, and reports it
later the more there is to report.

Click through. Hour 12: the table dose looks perfect, 100% of the
interval above MIC, and she is still making almost no urine. Hour 24 is
the slide that matters - her urine turned on overnight and her measured
clearance is already 117 mL/min, but the morning creatinine is 2.0,
Cockcroft-Gault reads 40, and the table says keep 1 g q12h. Nobody is
wrong at the bedside; the number everyone is looking at is reporting the
kidney she had yesterday. Hours 24-36: 50% of the interval above MIC.
Hours 36-48: 44% - scraping the classical 40% fT\>MIC carbapenem target
and nowhere near the 100% fT\>MIC used in critical illness. Against 4x
MIC the four intervals are 86, 71, 28 and 23%. Nearly 13 of the 48 hours
are spent below MIC, the first gap opening at hour 30. The creatinine
only reads 0.5 on the morning of day 3, by which time the hours below
the MIC are over and done. Cockcroft-Gault here is for a woman of 82 kg:
38 mL/min at admission, 40 at hour 24.

If asked what she should have had: the prompt to reassess was the urine
output, not the creatinine; the dose itself should follow a measured
clearance or a drug concentration. The same gram given q8h as a
30-minute infusion takes the last interval from 44% to 56%, q8h over 3 h
to 79%, and 2 g q8h over 3 h reaches 100%.

Last build, three trajectories (30_aki_three_trajectories.R; same
meropenem model, plateau 20, 100 or 160 mL/min), table dose 1 g q12h
against the unreduced standard dose 1 g q8h, both as 30-minute infusions
with no loading dose; extended infusion is deliberately left out here
and returns in the table before the prolonged-infusion slide. No
recovery: trough at 48 h 17 mg/L vs 8 mg/L, neither ever below MIC; 45
mg/L is a proposed trough threshold from retrospective data (Imani 2017,
used by Roberts 2025), not a boundary between safe and toxic treatment.
This applies to meropenem, not cefepime. Recovery to baseline: 8 h below
MIC on the table dose, 0.3 h on the standard dose (the last trough is
1.9 mg/L). Augmented clearance: 13 h vs 7 h. If challenged. Builds 1-6
are the unfavourable corner on purpose: an anuric Child-Pugh B patient
reaching 117 mL/min by hour 24 is optimistic for cirrhosis, where AKI
often persists, and peritonitis isolates usually have meropenem MICs far
below the 2 mg/L breakpoint, so time below the real MIC is shorter than
drawn. The honest framing: in this simulated patient the unreduced
regimen increases exposure without exceeding the selected retrospective
toxicity threshold, and the reduced regimen spends hours below the
selected MIC if she recovers. One simulated trough does not establish
safety, and individual patients may behave differently. Note also that
the fix is not simply the unreduced dose: at a clearance of 160 even 1 g
q8h over 3 h covers only 79% of the last interval, so the dose has to
follow the measured clearance upward. One deterministic patient, no
between-patient variability, and the trajectory is mine. The plateau
drives the headline number: the slide uses 160 mL/min and the last
interval is 44%; at 130 it is 52%, at 190 it is 38%. Concede that and
keep the structural point, which does not depend on the exact plateau -
a dose fixed on the admission creatinine is a dose fixed on the worst
kidney function the patient will have.

Meropenem is about 2% protein bound, so unbound and total concentrations
are taken as equal.

Model attribution and sensitivity (32_bastida_model_sensitivity.R;
backup slide). This is an illustrative model: only the volume and the
typical clearance come from Bastida 2020. The linear clearance
relationship (2.4 + 0.085 x CrCl) and the kidney trajectory are mine.
Bastida’s published covariate model is a power function, CL = 8.35 x
(CrCl/77.1)^0.528 x (MELD/18.7)^-0.547; I reconstructed that equation
from excerpts of the publisher’s page, so check it against the PDF
before quoting it. With MELD at the cohort median it gives the same
clearance at 20 mL/min (4.1 L/h) and less at high clearance: 9.6 instead
of 10.9 L/h at 100 mL/min, 12.3 instead of 16.0 L/h at 160. Hours below
the MIC then become: table dose 6 instead of 8 (recovery to baseline)
and 10 instead of 13 (augmented clearance); standard dose 0 and 3
instead of 0.3 and 7; and a loading dose with 1 g q8h by extended
infusion stays above the MIC in all three kidneys. The direction holds;
the size depends on my clearance relationship.

## Slide 6 · In one clinical database of hospitalised infections, 57% of admission AKI resolved within 48 hours

*about 1 min, clock 5:51*

In one database of hospitalised patients with infection, Crass 2019,
kidney injury was already present at diagnosis in about one in four
pneumonias and one in five abdominal or urinary infections.

On the right, the number to remember: of 100 patients with kidney injury
at diagnosis, 57 had recovered by 48 hours. That is not the expected
rate for our patient: anuria with cirrhosis and septic shock recovers
less often.

Dosing tables come from stable chronic kidney disease. So a dose reduced
on day 1 may be a dose reduced for an injury that has gone by day 3.
That is a reason to reassess every day, not a rule about when to reduce.

Transition: does reducing early cause harm?

#### Background and if asked

Dose-adjustment tables come from stable chronic kidney disease; our
patients have unstable kidney function. Crass 2019 abstract: AKI on
admission in 27.1% (pneumonia), 19.5% (intra-abdominal), 20.0%
(urinary), 9.7% (skin); resolved by 48 h in 57.2%. AKI-EPI (Hoste 2015):
1032 of 1802 ICU patients (57.3%, 95% CI 55.0-59.6) had AKI. In
cirrhosis with septic shock, renal dysfunction was present in 71.5% vs
54.8% without cirrhosis (Galbois 2014). These are general infection
cohorts; resolution is less frequent in cirrhosis with HRS-AKI, so do
not quote 57% for our patient specifically.

## Slide 7 <c2><b7> At CrCl 30–50 mL/min, reduced β-lactam doses went with lower cure: a signal of underexposure, not proof

*about 1.25 min, clock 7:06*

Two kinds of signal, both weak, both pointing the same way.

On the left, the registration trials. Two labels carry a precaution: in
intra-abdominal infection, cure was under 50% in patients with a
baseline creatinine clearance of 30 to 50, against about 70% with
meropenem. Look at the error bars: these are subgroups of 36 and 66
patients. Meropenem was dose-reduced too, so the contrast is how deeply
the dose was cut.

On the right, one cohort: adjustment after rather than within 24 hours
went with lower in-hospital mortality. It is observational, in patients
who had all survived 48 hours, and the group adjusted early was sicker
at baseline.

So these findings raise concern about underexposure when kidney function
is changing quickly. They do not establish the best time to adjust. The
ceftolozane-tazobactam label itself asks for kidney function to be
checked at least daily.

Transition: if not a dose fixed on the admission creatinine, then what?

#### Background and if asked

Association, not proof; neither registration trial randomised early
against delayed renal adjustment, so neither can show that early
reduction caused the difference. Both FDA labels carry a precaution that
cIAI cure was lower at CrCl 30-50 mL/min: ceftolozane/tazobactam 47.8%
(11/23) vs meropenem 69.2% (9/13), against 85.2% vs 87.9% above 50;
ceftazidime/avibactam 45% (14/31) vs 74% (26/35). The
ceftazidime/avibactam label adds that these patients received a 33%
lower daily dose than is now recommended: the renal adjustment itself
was revised upward. Caveats: small subgroups (36 and 66 patients); these
were patients with baseline CrCl 30-50 dosed down for the whole course,
not specifically AKI in the first 48 h, so the link to transient AKI is
the Crass hypothesis, not an observation; in RECLAIM the meropenem
comparator was also reduced, to 1 g q12h, and the between-arm difference
in the clinically evaluable population was -16.0% (95% CI -38.2 to 6.9)
in a subgroup of about 8% of the MITT population (check the ASPECT-cIAI
protocol for the same point before saying it of ceftolozane); error bars
are Wilson intervals computed from the label counts; Kullar 2017 showed
the ceftolozane difference disappears in the microbiologically evaluable
population (72.7% vs 71.4%). Horstink 2025: 11 studies, 1,407 patients,
high risk of bias. Aldardeer 2024: prospective observational, 224 of
1,185 screened; adjustment of the β-lactam within 24 h of sepsis
recognition (84, ‘early’) against after 24 h (140, ‘late’); late vs
early HR 0.588 (0.355-0.974) for in-hospital mortality. The study
excluded patients who died or started renal replacement within 48 h, so
simple immortal-time bias is not the right criticism. The real limits:
selected 48-hour survivors, confounding by indication (the early group
had higher APACHE II, age and creatinine; the late group recovered from
AKI by 48 h more often, 70.7% vs 47.6%), and a comparison of within vs
after 24 h that says nothing about a 48-hour policy. It cannot establish
causality or define the best adjustment time. Wide-therapeutic-index
drugs only. The ceftolozane/tazobactam label (section 5.1) itself asks
for creatinine clearance to be monitored at least daily in patients with
changing renal function and the dose adjusted accordingly.

## Slide 8 · Simulation: a loading dose and extended infusion narrow the gap; escalation follows measured clearance

*about 1.25 min, clock 8:21*

The same table, with two columns added. On the left, what you have seen:
the table dose, and the standard gram every 8 hours, which still left
her 7 hours below the MIC with augmented clearance.

In the box: a 2-gram loading dose, then the same gram every 8 hours
given over 3 hours. Same daily dose, and the gap shrinks from 7 hours to
3. With 2 grams every 8 hours it closes.

Now the top right cell, in amber. Had her kidney not recovered, 2 grams
every 8 hours would take her trough to 40 mg/L, close to the proposed
threshold. So the higher dose is for the patient whose clearance has
been measured and is high, not for everyone on day 1. And a caution on
my own model: with the clearance relationship published by Bastida, the
gram every 8 hours by extended infusion is already enough at this MIC.

Transition: that is a simulation. What do the trials say?

#### Background and if asked

Four regimens, three kidney trajectories (30_aki_three_trajectories.R).
Hours below MIC in the first 48 h, table / standard / load + 1 g EI /
load + 2 g EI: no recovery 0 / 0 / 0 / 0, with troughs at 48 h of 8 / 17
/ 20 / 40 mg/L; recovery to baseline 8 / 0.3 / 0 / 0; augmented
clearance 13 / 7 / 3 / 0. The loading dose and the extended infusion are
not separated here; with a 4.8 h half-life at admission the load mainly
matters for the first interval, and the extended infusion for the later
ones. One deterministic patient, MIC at the breakpoint. 2 g q8h is above
the labelled meropenem dose for most indications. Sensitivity to the
clearance model (backup slide): with Bastida’s published power
relationship instead of my linear one, the augmented-clearance row reads
10 / 3 / 0 / 0 hours below the MIC, so the loading dose with 1 g q8h by
extended infusion is already enough at this MIC and the 2 g step is not
needed. 45 mg/L is a proposed threshold from retrospective data, not a
toxicity boundary.

## Slide 9 · Prolonged infusion after a loading dose: lower mortality in pooled trials, not significant in the two largest

*about 1 min, clock 9:21*

The trials tested the same idea: a loading dose, then a prolonged
infusion.

MERCY, 607 patients: 90-day mortality was the same in both arms, risk
ratio 1.00. BLING III, 7,000 patients: 24.9% against 26.8%. The primary
analysis gave an odds ratio of 0.91, with an interval from 0.81 to 1.01.
The prespecified adjusted analysis gave 0.89, 0.79 to 0.99, and clinical
cure was higher, 56% against 50%. So the largest trial points toward
benefit without settling it on its primary analysis.

The two pooled estimates below include those trials, so read them as the
summary, not as two more independent results: a risk ratio of 0.86, with
a Bayesian credible interval, and 0.91. Surviving Sepsis 2026 makes a
strong recommendation, on moderate-certainty evidence, for prolonged
infusion for maintenance after a loading dose.

Transition: the loading dose matters most in exactly our patient.

#### Background and if asked

How to dose early: a loading dose, then prolonged infusion. MERCY (n =
607; continuous vs intermittent meropenem): primary outcome was a
composite of all-cause mortality and emergence of pandrug- or
extensively drug-resistant bacteria at day 28, RR 0.96 (0.81-1.13); that
is the 0.96 on the earlier version of this slide. Mortality at 28 days
RR 0.92 (0.73-1.17); at 90 days 127 of 303 vs 127 of 304, RR 1.00
(0.83-1.21), which is the row plotted. BLING III (n = 7,031): 90-day
mortality 24.9% vs 26.8%; primary analysis OR 0.91 (0.81-1.01), P =
0.08; prespecified analysis adjusted for sex, APACHE II score, admission
source and β-lactam, OR 0.89 (0.79-0.99), P = 0.04; clinical cure 55.7%
vs 50.0%, OR 1.26 (1.15-1.38). Abdul-Aziz 2024, 18 RCTs (n = 9,108): RR
0.86 (95% credible interval 0.72-0.98). Hong 2026 focused update, 28
RCTs: RR 0.91 (0.85-0.97). Surviving Sepsis 2026 recommendation 33:
strong, moderate certainty, prolonged infusion for maintenance after a
loading dose. The figure labels each row with its effect measure (RR or
OR) and marks the credible interval; odds ratios and risk ratios are not
interchangeable, and both meta-analyses contain MERCY and BLING III, so
the rows are not independent evidence. The simulation that used to sit
beside the forest plot is now a backup slide; it offers one possible
pharmacokinetic explanation for heterogeneous trial effects (benefit
concentrated at high clearance and stringent targets), not the
explanation.

## Slide 10 · In liver failure on CVVHD, a loading dose lifts day-1 attainment of a stringent meropenem target (simulation)

*about 1 min, clock 10:21*

In acute-on-chronic liver failure, ascites and fluid enlarge the
distribution volume. Grensemann built a model from 19 patients on
continuous haemodialysis, 8 of them with liver failure, and simulated
regimens against a stringent target: 95% of day 1 above 8 mg/L, four
times the Pseudomonas cut-off.

With 1 gram every 8 hours as a short infusion, 18% of simulated
liver-failure patients reached it. Stretching the infusion to 4 hours
without a load: 30%. Adding a 2-gram loading dose: 94%. Against the
Enterobacterales target every regimen was adequate, so this is about the
hard-to-treat organism.

It is a simulation from 19 patients, so treat the size loosely. The
direction is pharmacology: the loading dose is set by volume, and her
volume is large. For our patient: a full loading dose, whatever the
creatinine says.

Transition: so is there any downside to giving more? Yes.

#### Background and if asked

This slide carries the loading-dose message. Grensemann 2020: 19
patients on continuous haemodialysis, 8 with ACLF; peripheral volume
38.6 vs 19.7 L (P = 0.05); Monte Carlo simulation (1,000 simulated
patients per group) from that small cohort. Day-1 target: 95% of the
first 24 h above 8 mg/L, four times the EUCAST epidemiological cut-off
for Pseudomonas (2 mg/L); this is a stringent target, not the
conventional one. Probability of attainment, ACLF vs no ACLF: 1 g q8h
short infusion 18% vs 48%; 1 g q8h over 4 h without a loading dose 30%
vs 67%; 2 g loading dose plus 1 g q8h over 4 h 94% vs 91%. Because the
paper simulated the 4-h infusion with and without the load, the load’s
contribution can be read off: 30% to 94%. For comparison, 2 g q8h as a
short infusion gave 85% vs 91%. For the Enterobacterales target (4 x
0.25 = 1 mg/L) every regimen reached 100% in both groups, so the result
is specific to the difficult organism. Bastida 2020 (n = 54): ACLF
affected V; creatinine clearance and MELD affected clearance. Bartoletti
2019 (n = 119, observational): continuous/extended infusion 30-day
mortality 16% vs 36%; adjusted HR 0.41. Our patient: Child-Pugh B with
ascites and low albumin, so a full loading dose regardless of the
creatinine.

## Slide 11 · Overexposure carries its own harm: in a cefepime TDM cohort, neurotoxicity tracked the trough

*about 1 min, clock 11:21*

This is the counterweight. Securing early exposure does not mean that
toxicity can wait: both matter from the first dose.

Cefepime is the clearest example. In Boschung-Pasquier’s cohort,
patients selected because a level had been requested, neurotoxicity
tracked the trough: no case below about 8 mg/L, and every patient at or
above 38. Those are the limits of that cohort, not universal boundaries.
Neurotoxicity appears a median of four days into therapy, late enough to
be called sepsis-associated delirium, and improves within about two days
of stopping. Four days is a median, not a safe period: a quarter of
cases start within two days.

Take-home: reassess cefepime promptly when kidney function deteriorates
or neurological symptoms appear, and use a concentration where you can
get one.

Transition: which raises the second claim. How do we know what the
kidney is doing?

#### Background and if asked

The counterweight: securing early exposure is not a licence for
overexposure, early or sustained. Medians and IQRs as reported;
patient-level data are not public, so no points are drawn.
Boschung-Pasquier 2020 (n = 319 with troughs): a retrospective cohort
selected because a cefepime level had been requested, so not a sample of
all treated patients; neurotoxicity in 23.2%; eGFR 35 vs 82 mL/min/1.73
m² in those with vs without neurotoxicity; median trough 21.6
(17.0-28.6) mg/L with neurotoxicity vs 6.3 (4.1-8.6) without; no case
below 7.7 mg/L and all patients at or above 38.1 mg/L, in that cohort.
Those two numbers describe one dataset and are not universal safety or
toxicity limits; the authors propose a target trough below 7.5 mg/L.
ACORN (n = 2,511): cefepime vs piperacillin-tazobactam, no difference in
AKI or death (OR 0.95, 0.80-1.13); fewer days alive and free of delirium
and coma with cefepime (OR 0.79, 0.65-0.95). Time course, if asked:
Payne 2017 (systematic review, 37 reports, 135 patients; median age 69,
renal dysfunction in 80%, ICU in 81%) found neurotoxicity a median of 4
days (IQR 2-6) after starting cefepime, so a quarter of cases began
within 2 days and the median is not a safe period - late enough that it
is usually attributed to the sepsis or to ICU delirium rather than to
the drug - and clinical improvement a median of 2 days (IQR 1-3) after
the intervention, which in 81% of cases was simply stopping the drug.
All 135 had altered mental status; reduced consciousness 47%, myoclonus
42%, confusion 42%, seizures 13%; every one of the 98 patients who had
an EEG had abnormalities, a quarter of them non-convulsive status
epilepticus. 26% occurred on doses appropriate for renal function, so a
correct dose does not exclude it. 87% survived and 89% improved once the
drug was stopped. Deliberately cefepime-only; vancomycin and
aminoglycoside toxicity belong to the narrow-index exception at the end.

## Slide 12 <c2><b7> 2 · Estimates mislead: measure where you can

*about 0.1 min, clock 11:27 · section divider*

Second claim: our estimates of organ function mislead.

## Slide 13 · Similar group means can conceal large individual errors: creatinine equations in ICU patients

*about 1 min, clock 12:27*

Baptista’s ICU cohort, redrawn: 54 patients with a normal creatinine and
more than 600 paired eight-hour urine collections.

The group means agreed: measured clearance 135.5, Cockcroft-Gault 135.7.
In the individual patient they did not: the correlation was 0.2 and the
limits of agreement about plus or minus 80%.

So an estimated clearance tells you about the average ICU patient, not
the one in the bed. A timed urinary creatinine clearance and cystatin C
add information. Neither is a measured GFR, and neither is the drug’s
clearance, which also depends on secretion, non-renal elimination and
any filter. I present them as better, not as the answer.

Transition: one group the creatinine cannot see at all.

#### Background and if asked

Baptista 2014 (54 ICU patients with normal creatinine, 644 paired 8-h
urinary clearances; 12 nested cut-off subgroups): no difference in means
(8-h CrCl 135.5 vs CG 135.7), but R = 0.2 and all equations
underestimated when measured CrCl \>120 and overestimated when \<120.
Carlier 2015 (inulin reference, n = 68): creatinine equations biased and
imprecise; measured urinary CrCl overestimated GFR; cystatin C equations
unbiased but still imprecise. Barreto 2023: eGFRcr-cysC was the best
predictor of cefepime clearance (n = 120), in a cohort that excluded
stage 2 or worse AKI, renal replacement and ECMO, so it does not cover
the unstable patients this talk is about. Hanna 2023 (n = 1,869 cancer
patients): eGFRcys \>30% lower than eGFRcr in 29%; vancomycin \>30 mg/L
24% vs 9%, adjusted OR 2.59 (1.08-7.03). Present measured CrCl and
cystatin C as complementary and better, not as the answer: a timed
urinary creatinine clearance is not a measured GFR (tubular secretion),
cystatin C has its own non-GFR determinants (inflammation,
corticosteroids, thyroid function), and neither is the drug’s clearance,
which also depends on tubular secretion, non-renal elimination and any
extracorporeal circuit. Statistical caveat, concede it if raised:
stratifying by the measured value, which is itself noisy, guarantees
that estimates look too low in the top strata and too high in the bottom
ones (regression to the mean). So do not lean on the “direction” of the
error from the left panel; the defensible findings are the correlation
of 0.2 and the limits of agreement. The reference here is an 8-h urinary
clearance, which Carlier showed overestimates inulin GFR.

## Slide 14 <c2><b7> About four in ten ICU patients in pooled studies have augmented renal clearance; it predicts low β-lactam troughs

*about 1 min, clock 13:27*

Augmented renal clearance is a creatinine clearance above about 130.
Pooled across studies it is present in roughly four in ten ICU patients,
but the studies are very heterogeneous and weighted toward trauma and
neuro-intensive care: young patients, trauma, sepsis after
resuscitation.

On the right, Udy’s cohort on standard doses: four in ten troughs were
below the MIC and seven in ten below four times the MIC, and a clearance
above 130 was the predictor. EXPAT and Wong 2018 agree: about 2.5 times
the odds of missing target.

This is the patient a creatinine-based estimate cannot see, because the
creatinine is ‘normal’. It is where our simulated patient was heading at
hour 24.

Transition: in liver disease the estimate fails in the other direction.

#### Background and if asked

Udy 2012 (n = 52): trough \>= MIC in 58% (30/52) and \>= 4x MIC in 31%
(16/52) overall. The abstract says CrCl \>= 130 was “associated with
trough \< MIC in 82% and \< 4x MIC in 72%”. Those two numbers cannot
both be the proportion of ARC patients below target (82% below MIC would
force at least 82% below 4x MIC), so they are probably the share of
sub-target troughs that came from ARC patients. They are NOT on the
slide; CHECK the full text before quoting either. Hefny 2022: pooled
prevalence 39%, but very heterogeneous and weighted toward trauma and
neuro ICUs. Abdulla 2020 (EXPAT, n = 147): 63.3% attained 100%
fT\>MIC(ECOFF); eGFR \>= 90 was a risk factor for non-attainment. Wong
2018: ARC raised the odds of missing 100% fT\>MIC (OR 2.47). Carrie
2018: with high-dose continuous infusion the underdosing rate was 12%.

## Slide 15 <c2><b7> In cirrhosis with measured GFR below 60, equations read high by 10 to 22 mL/min/1.73 m² on average

*about 1 min, clock 14:27*

In cirrhosis, muscle mass is low and creatinine production falls, so
creatinine overstates kidney function.

This meta-analysis looked at the subgroup that matters: measured GFR
below 60. Every equation read high, by 10 to 22 mL/min on average. That
is a pooled bias, not a correction to subtract from your patient’s
result. But it gives the direction: the number that a nomogram uses for
vancomycin or an aminoglycoside tends to be too high, and that is how
narrow-index drugs get overdosed in cirrhosis.

Practical line: in decompensated cirrhosis, do not dose a narrow-index
drug on a creatinine equation alone. Use cystatin C if you have it, and
drug levels.

Transition: if the estimate misleads, measure the drug. Does that work?

#### Background and if asked

The liver counterpart of the creatinine-equation slide in this section,
and the place where narrow-index drugs get overdosed. Singapura 2021:
across all levels of GFR, creatinine-based equations overestimate (SMD
0.51), cystatin C-based equations underestimate (SMD -0.3), and the
combined creatinine-cystatin C equation is least biased (-3.6
mL/min/1.73 m2) but imprecise. The clinically important subset is
measured GFR below 60, where decisions about dosing and about
simultaneous liver-kidney transplantation are made: every equation
overestimated, pooled +21.7 (17.7-25.7). The least biased were CKD-EPI
cystatin C +10.3 and GRAIL +12.6, but GRAIL was evaluated in a single
study and the confidence intervals overlap, so do not present any
equation as the solution. The consequence, as a direction and not as a
correction to apply to one patient’s result: on average a measured GFR
of 30 would be reported as roughly 40 to 52 depending on the equation,
and that is the number a nomogram or a pharmacy system uses to pick an
aminoglycoside or vancomycin dose. Ascites alone adds about +8.3.
Practical line: in decompensated cirrhosis with suspected kidney
dysfunction, do not dose narrow-index drugs on a creatinine equation;
cystatin C and drug levels are the usable tools, and use HRS-AKI
terminology from the 2024 ADQI-ICA consensus. Be careful recommending a
timed urine collection here: tubular secretion of creatinine rises as
GFR falls, so measured urinary clearance also overestimates true GFR in
cirrhosis. Two caveats on the figure: the below-60 subset is only 6
studies and 467 patients, and selecting patients on a low measured GFR
inflates the apparent overestimate somewhat (regression to the mean).
The 10-22 range runs from the least biased single equation to the pooled
estimate.

## Slide 16 · Randomised trials of TDM and model-informed dosing: inconsistent exposure gains, no proven clinical benefit

*about 1.5 min, clock 15:57*

Three randomised trials, three different interventions. Compare the arms
within each trial, because each used its own target.

TARGET tested daily drug-level monitoring of piperacillin-tazobactam:
attainment more than doubled, 15 to 37%. DOLPHIN tested model-informed
dosing from measured concentrations, unbound for the highly bound drugs,
with the first sample within 36 hours: at the day-3 reassessment there
was no difference, 60% in both arms. Right Dose, Right Now tested dosing
software, without drug-level feedback for the β-lactams: ciprofloxacin
went from 3 to 69%, and meropenem and ceftriaxone did not improve.

None improved a clinical outcome, and none was designed around survival.
A meta-analysis that adds retrospective cohorts finds better clinical
cure and no effect on mortality. Surviving Sepsis 2026 suggests
antimicrobial TDM case by case, on very low certainty evidence.

So I will not tell you that measuring is proven. The implementations
that were tested did not improve outcomes. Timing, model performance,
target choice and patient selection are all possible explanations, and
the trials do not tell us which. The candidates for benefit are
augmented clearance, renal replacement therapy and the highly bound
drugs.

Transition: renal replacement therapy is where exposure is hardest to
predict.

#### Background and if asked

Measuring is rational but unproven; say so, because the section title
invites the challenge. TARGET was underpowered for mortality (28-day
21.6% vs 25.8%, RR 0.8, 95% CI 0.5-1.3, p = 0.44), which is the fair
reply to “no benefit”. Targets differ between trials; compare arms
within a trial. TARGET: 14.6% to 37.3%, SOFA unchanged. Right Dose,
Right Now (252 consented): bedside dosing software (AutoKinetics); only
vancomycin had routine drug-level feedback, and the ciprofloxacin,
meropenem and ceftriaxone samples were stored and assayed after the
trial, so for those drugs this was model-based dosing without TDM.
Attainment in the first 24 h, software vs control: ciprofloxacin 29 of
42 (69%) vs 1 of 29 (3%); meropenem 12 of 19 (63%) vs 12 of 15 (80%);
ceftriaxone 37 of 39 (95%) vs 31 of 32 (97%); vancomycin not improved;
clinical endpoints unchanged. DOLPHIN (primary endpoint ICU length of
stay): model-informed dosing from measured concentrations; unbound
concentrations were measured for ceftriaxone and flucloxacillin.
Patients were randomised and first sampled within 36 h of starting the
antibiotic (median first sample 19.6 h), with dosing advice within 12 h
of sampling, so the intervention was not late; day 3 on the figure is
the reassessment point. Attainment pooled across β-lactams and
ciprofloxacin (about 30% of the cohort received ciprofloxacin), MIPD vs
standard: 55.6% vs 60.9% at day 1, 59.5% (69 of 116) vs 60.4% (64 of
106) at day 3, 60% vs 50% at day 5, none significant; the main paper
does not report β-lactam attainment by arm. ICU stay adjusted IRR 1.16
(0.96-1.41), crude 1.12; β-lactam subgroup IRR 1.20 (0.96-1.52).
Mortality numerically higher with MIPD, none significant: ICU 21.7% vs
18.1%, 28-day 26.5% vs 24.6% (adjusted OR 1.04, 0.65-1.66), hospital
28.0% vs 25.6%, 6-month 36.5% vs 32.2%. Surviving Sepsis 2026,
recommendation 34: antimicrobial TDM suggested case by case in selected
patients (conditional, very low certainty); the recommendation is not
specific to β-lactams. Interpretation: the tested implementations did
not improve clinical outcomes. Timing, model performance, target
selection and patient selection are possible explanations, but the
trials do not establish which one is responsible; do not say the trials
failed because they measured total drug, since DOLPHIN measured unbound
drug for the highly bound agents. Candidates for benefit: augmented
clearance, RRT, highly bound drugs, toxicity risk. Meta-analysis (Pai
Mangalore 2022), moved here from the slide footer: eleven studies (4
randomised trials, 7 retrospective cohorts including 3 conference
abstracts; n = 1,463); TDM-guided dosing was associated with improved
clinical cure (RR 1.17, 1.04-1.31), microbiological cure (RR 1.14,
1.03-1.27), less treatment failure (RR 0.79, 0.66-0.94) and target
attainment (RR 1.85, 1.08-3.16); randomised trials only (2 trials),
clinical cure RR 1.47 (0.67-3.20), recalculated from its Figure 3; no
association with mortality or length of stay.

## Slide 17 · During renal replacement therapy (RRT), urine output and RRT intensity set the dose

*about 1.25 min, clock 17:12*

A dosing nomogram for meropenem, redrawn from Roberts 2025: 300 patients
on renal replacement in 22 ICUs, from the SMARRT study and similar
pharmacokinetic studies.

Only two things change the dose: urine output and RRT intensity, and
only when you aim at the higher target. For the standard target, 1 to
1.5 grams a day by continuous infusion is enough in every cell. For the
higher target, 2 grams if the patient is anuric, 3 grams once urine
output returns.

The red line holds two different numbers. The median dose actually
prescribed was 3 grams a day. Low concentrations were rare, about 1%.
Nearly one in five patients were above 20 mg/L, ten times the
breakpoint: more exposure than the target needs, which is not the same
as demonstrated harm. Only 1.5% were above the proposed toxicity
threshold of 45. And the nomogram comes from simulation; nobody has yet
shown that using it improves outcomes.

Transition: for the newer agents, the same idea is now written into the
labels.

#### Background and if asked

Roberts 2025: combined dataset of 300 patients (179 from the SMARRT
study and 121 from similar pharmacokinetic studies), 22 ICUs, 12
countries; population PK models externally validated (mean prediction
error -5.2% for meropenem), then Monte Carlo simulation. Read the grid:
only two variables move the dose - urine output and RRT intensity - and
only when you aim at the higher target. For the standard target (unbound
steady state \>= 2 mg/L, i.e. 100% fT\>MIC and 4xMIC for
Enterobacterales) the answer is 1-1.5 g/day by continuous infusion in
EVERY cell. The higher target (\>= 4-8 mg/L, empirical or 4xMIC for
Pseudomonas) needs 2 g if anuric on CRRT, 3 g once urine output reaches
500 mL/24 h or SLED is long and intense, up to 3-4 g. All after a 1 g
loading dose over 30 min; all as continuous infusion, which in every
simulated scenario reached target with a LOWER daily dose than short
infusion. The message for an ICU audience is the red line, read
carefully: the median dose actually prescribed in this cohort was 3
g/day; meropenem troughs were below 2 mg/L in 1.3% of cases, and 18.5%
of patients were above 20 mg/L and 1.5% above 45 mg/L (the paper gives
percentages, not counts). Above 20 mg/L (ten times the breakpoint) means
higher exposure than the target requires, not demonstrated toxicity; 45
mg/L is the proposed toxicity threshold (Imani 2017), and only 1.5%
exceeded it. So say that higher-than-needed concentrations were more
common than low ones, not that these patients were toxic. Caveats:
observational PK, no clinical outcomes, the nomogram is
simulation-derived and has not been shown to improve outcomes, and the
authors note the toxicity thresholds come from retrospective data. The
piperacillin/tazobactam nomogram is Table 3 of the same paper (6 g/0.725
g-8 g/1 g per day CI standard; up to 16/2 g for the higher target).
Earlier SMARRT report (Roberts 2021) gives the trough distributions:
failure to reach the lower target in 4% meropenem, 4% piperacillin, 55%
vancomycin; the higher target in 26%, 36% and 72%. The six CRRT bedside
rules are a backup slide.

## Slide 18 · On CRRT the delivered effluent rate helps set the dose; residual kidney function still counts

*about 1.5 min, clock 18:42*

On CRRT the filter adds a clearance: roughly the effluent rate times the
sieving coefficient. For β-lactams the coefficient is close to 1.
Micafungin, more than 99% bound, is barely removed.

Total clearance is still three things added together: what is left of
the kidney, non-renal clearance, and the filter. The effluent rate
drives the third. The cefiderocol label was the first to dose by it:
four bands, from 1.5 grams every 12 hours at 2 L/h or less up to the
full 2 grams every 8 hours above 4. The European aztreonam-avibactam
product information has two bands, each with its own loading dose, and
nothing between 2 and 3 L/h. The other two panels are ex vivo proposals,
not label text.

Look at the shape, not the numbers: the dose climbs with the effluent
rate, back toward the normal dose. Both labels call these initial doses
that assume no residual kidney function. So recalculate when the
delivered effluent rate or the urine output changes.

Transition: so far, organ function. The third claim is about the drug
itself: how much of it is free.

#### Background and if asked

The previous slide said RRT intensity sets the dose; this is the same
idea made operational. Total clearance on CRRT is residual renal
clearance plus non-renal clearance plus extracorporeal clearance; the
effluent rate determines only the last term, so it does not replace the
creatinine clearance, it adds to what is left of it. For a freely
filtered drug the filter’s clearance is the sieving (CVVH) or saturation
(CVVHD) coefficient times the effluent rate, and the coefficient is
close to the unbound fraction. Every ex vivo study from the Hartford
group finds the same thing: effluent rate is the main driver, and mode,
filter type and dilution point barely move the dose. Cefiderocol was the
first label to say so: in vitro CRRT clearance 0.497 + 0.655 x effluent
(L/h), mean coefficient 0.90, and four dose bands from 1.5 g q12h at 2
L/h or less to 2 g q8h at 4.1 L/h or more, chosen to reproduce the
exposure of 2 g q8h without CRRT. Fouad 2024 checked it prospectively in
14 CVVHDF patients at 2.08-5.06 L/h: all reached 100% fT\>MIC up to 8
mg/L, daily AUC 1444 mg.h/L, as in phase 3. Effluent means everything
that leaves the circuit: ultrafiltrate in CVVH, dialysate in CVVHD, both
in CVVHDF, including net fluid removal.

Aztreonam-avibactam: on the panel, Shields said there are no labelled
CRRT doses and described ex vivo data from IDWeek (0.9 g q8h at 3 L/h or
less, 1 g q6h above, loading dose still needed). That is true of the US
label (revised 6/2026), but the EU product information (as published by
the EMA in November 2026; file dated 5 Nov 2026, with the revision-date
field left blank) already has a CRRT table built on ex vivo work: 1-2
L/h, loading 1.35/0.45 g then 0.675/0.225 g q8h (0.9 g combined, the
panel’s number); 3-5 L/h, loading 2/0.67 g then 0.75/0.25 g q6h (1 g
combined). Note that the loading dose differs by band, and that the
table is described as initial dosing that assumes no residual renal
function. The SmPC gives no instruction for effluent rates between 2 and
3 L/h, and the panel put the cut-off at 3 L/h; taking the higher band in
that gap is my pragmatic suggestion, not label text.
Sulbactam-durlobactam (1 g/1 g q8h below 3 L/h, q6h at 3-5) and
cefepime-taniborbactam (1 g/0.25 g q8h below 3.5 L/h, 2 g/0.5 g q8h at
3.5 or more) are ex vivo proposals, not label text.

If asked why meropenem in SMARRT barely moved with intensity: at the
standard target the dose was 1-1.5 g/day in every cell; the effluent
signal appears at the higher target, and meropenem keeps meaningful
non-renal clearance. The relationship is the same; the margin is wider.
Micafungin is the counter-example: coefficient below 0.01, so no CRRT
adjustment.

## Slide 19 <c2><b7> 3 · Protein binding is not a constant

*about 0.25 min, clock 18:57 · section divider*

Third claim: protein binding is not a constant. Only unbound drug is
active, and what low albumin does to it is being argued in the journals
this month.

## Slide 20 · If only binding changes, unbound exposure is preserved; the trough depends on what else changes (model)

*about 1.75 min, clock 20:42*

This is a model, and I will tell you which part is algebra and which
part is assumption.

The algebra. For a highly bound, low-extraction drug like ertapenem,
when albumin falls the unbound fraction rises and total clearance rises
with it. The clearance of unbound drug does not change. So, with unbound
clearance held constant, the model preserves the average unbound
exposure: 1.5 mg/L in both curves. That is the classical argument that
binding changes do not matter.

The assumption is what happens to the half-life. On the left I let only
the binding change. The half-life shortens from 4 hours to 2.7, and the
trough falls five-fold. That is a result of this scenario, not an
inevitability.

On the right, the same low albumin with one more change in each row. Add
the expanded extracellular volume of a resuscitated patient: the
half-life is back to 4.5 hours and the penalty has gone. Add kidney
injury: the trough is higher than normal. Add augmented clearance: it
collapses. So low albumin alone does not tell you the trough. The kidney
and the volume do.

The open circles are 500 mg every 12 hours, the same daily dose. In
every row the trough is higher. That regimen is named in the guidance
and in this month’s correspondence as something to study; it is not
licensed and it has no outcome data.

Transition: so which row do real patients follow? We have measurements.

#### Background and if asked

What is algebra and what is assumed (27_binding_trough_mechanism.R). For
a restrictively cleared, low-extraction drug, total clearance is the
unbound fraction times the unbound intrinsic clearance. If the unbound
intrinsic clearance is held constant, total clearance rises by the same
factor as the unbound fraction and the unbound AUC, dose divided by
unbound clearance, does not move: 36.1 mg.h/L, an average of 1.50 mg/L,
whatever the albumin and whatever the interval. This is conditional on
the assumption; if unbound clearance changes (kidney injury, augmented
clearance), unbound AUC changes with it.

Left panel, binding-only scenario: unbound fraction 5% to 15%, tissue
volume and unbound clearance held constant. Half-life 4.0 h becomes 2.7
h, the unbound trough at 1 g once daily falls from 0.10 to 0.02 mg/L and
fT\>MIC (0.5 mg/L) from 62% to 48%. Present this as the output of a
scenario, not as what low albumin does.

Right panel, each scenario a stated assumption added to the low albumin:
expanded extracellular volume (tissue volume x 1.9, total V 27 L):
half-life 4.5 h, trough 0.15 mg/L, fT\>MIC 67%, unbound AUC unchanged.
Kidney injury (unbound clearance halved): half-life 5.3 h, unbound AUC
doubles to 72 mg.h/L, trough 0.45 mg/L, fT\>MIC 97%. Augmented clearance
(unbound clearance x 1.5): half-life 1.8 h, unbound AUC 24 mg.h/L,
trough 0.001 mg/L, fT\>MIC 32%. With 500 mg q12h the troughs are 0.47
(normal albumin), 0.23, 0.54, 1.29 and 0.05 mg/L, and fT\>MIC 97%, 75%,
100%, 100% and 50%. A backup slide shows the same daily dose at q24h,
q12h, q8h, q6h and as a continuous infusion in the binding-only
scenario.

Measured support for the volume scenario: in Burkhardt 2007 (17 patients
with ventilator-associated pneumonia) total clearance was about twice
the volunteer value (43 vs 20 mL/min) and so was the volume (17 vs 8 L),
and the half-life was unchanged, 4.15 h. Du 2026 (physiologically based
model plus TDM, elderly patients): the model predicted a roughly
two-fold higher unbound AUC in hypoalbuminaemic patients, because their
unbound clearance was lower, and measured unbound troughs were not
significantly related to albumin (P = 0.057); the authors propose 0.5 g
q12h with TDM. The IDSA 2026 guidance says 1.5 g daily or 12-hourly
dosing may mitigate target-attainment concerns but that outcome data are
limited; it does not mention TDM.

If challenged: one deterministic patient, parameters chosen so that the
normal-albumin case reproduces ertapenem’s 4 h half-life; the 5% to 15%
shift is conservative, since Liebchen 2014 measured 31-54% unbound in
ICU patients. 48% fT\>MIC still clears the conventional 40% carbapenem
target at the breakpoint MIC, so the binding-only scenario could not by
itself explain a mortality odds ratio of 4.6. The same identity cuts
against the caspofungin backup slide: a lower total AUC with low albumin
does not by itself mean a lower unbound AUC.

## Slide 21 · Measured ertapenem half-life in ICU patients is no shorter than in volunteers: the case against it is contested

*about 1.5 min, clock 22:12*

This month’s Clinical Infectious Diseases carries the argument. The IDSA
2026 guidance prefers meropenem or imipenem over ertapenem for ESBL
infections in patients who are critically ill or hypoalbuminaemic. Its
reason: a higher unbound fraction, enhanced clearance and a shortened
half-life.

Gandia and colleagues went back to the studies the guidance cites. On
the left: the measured half-life is 4 to 5 hours in ICU patients, the
same as in volunteers, for total and for unbound drug. The red dashed
line is the 2.7 hours that my binding-only model predicted. Real
patients did not follow it. Their argument: do not exclude ertapenem on
this reasoning; optimise it, with 12-hourly dosing and unbound levels.

Heil and Justo replied for the guidance and conceded that the sentence
was an oversimplification: half-life depends on volume and clearance,
both change in critical illness, and albumin’s own effect cannot be
isolated. They keep the advice as caution with imperfect data, not as
proof.

Two caveats of mine. These are studies of 6, 8 and 17 patients. And in
two of them, unbound concentrations still fell below target late in the
interval in some patients.

Transition: so does low albumin show up in outcomes?

#### Background and if asked

The exchange, published online in Clinical Infectious Diseases in
November 2026. IDSA 2026 guidance, question 1.3: ertapenem, imipenem and
meropenem are all preferred for ESBL-producing Enterobacterales
infections outside the urinary tract, with imipenem or meropenem
preferred in patients who are critically ill and/or hypoalbuminaemic;
the pharmacokinetic sentence is that a higher unbound fraction leads to
“enhanced clearance and a shortened serum half-life”; the guidance calls
the clinical data limited and conflicting. The 2024 version was worded
more strongly.

Gandia et al. (letter): the statement conflates total clearance with
elimination of the active unbound drug; their Table 1 gathers the
half-lives in the figure. Critically ill: Burkhardt 2007, 4.15 (SD 1.33)
h; Liebchen 2014, total 4.71 (range 3.76-6.52) and unbound 4.36
(3.25-8.15) h; Brink 2009, geometric means 4.5 h total and 4.8 h unbound
(arithmetic means 5.7 and 10.1 h, with very large standard deviations).
Volunteers: Pletz 2004, 4.5 h after a single dose and 4.3 h at steady
state; Majumdar 3.8 h; Musson, unbound, 4.7 h. They cite Jung 2026 (next
slide) and argue for optimisation, 12-hourly dosing and unbound TDM, and
that steering patients to meropenem has an ecological cost.

Heil and Justo (reply, two of the guidance authors): concede
“oversimplification”; half-life is a hybrid of volume and clearance; in
critical illness renal function, fluid status and albumin move together,
so albumin cannot be isolated. They use dalbavancin as the example
(Lodise 2026: albumin was related to the unbound fraction but was not a
covariate on clearance). They support studying a 2 g loading dose, 500
mg to 1 g every 12 hours, and TDM.

What the same three ICU studies also showed, and why the caution is not
empty: in Burkhardt, estimated (not measured) unbound concentrations
stayed above 2 mg/L for only about 6 h of the 24; in Brink, two patients
had unbound concentrations above 1 mg/L for only about 7 h; in Liebchen,
unbound concentrations exceeded 2 mg/L for a median 72% of the interval,
with unbound fractions of 31-54%. So the half-life argument fails, but
low late-interval unbound concentrations in individual patients are
real; the mechanism is more likely clearance and volume than albumin
itself.

Verification status: Pletz confirmed in the paper’s own table; Liebchen
and Burkhardt matched to text fragments of the originals; the Brink
half-lives could not be checked in the original and rest on Gandia’s
table. Speak of “the studies as tabulated by Gandia”.

## Slide 22 · Cohorts link low albumin to worse outcomes; the largest carbapenem comparison found no drug-specific effect

*about 1.5 min, clock 23:42*

Several cohorts associate hypoalbuminaemia with poorer outcomes. The
question is whether that is the drug or the patient.

Top left, Zusman 2015: 279 patients in one centre. Low albumin went with
death on ertapenem, odds ratio 4.6, and not on meropenem or imipenem,
1.2. That contrast is what the guidance rests on.

Below it, Jung 2026: 573 patients with ESBL bacteraemia in three
hospitals. Lower albumin predicted death to the same degree with either
carbapenem; the interaction was null. Read it with care: the intervals
are wide, and the authors call it supportive, not definitive.

On the right, ceftriaxone in ICU patients: 2 grams did better than 1
gram overall. In the low-albumin subgroup the difference looks larger,
but that is 54 patients, unadjusted and not significant. It is not
evidence for an albumin-based dose rule.

The caveat that covers all of it: albumin is one of the strongest
prognostic markers in medicine, so every study here compares sick with
sicker.

What I take from it: for a critically ill patient with an ESBL infection
and low albumin, the guidance still prefers meropenem or imipenem, as
caution. For highly bound drugs, interpret a total concentration
carefully and measure unbound drug where you can.

Transition: let me pull the three claims together.

#### Background and if asked

Is there outcome evidence? Associations, yes; a drug-specific effect of
albumin, not established. Albumin is one of the strongest prognostic
markers in hospital medicine, so every cohort compares sick with sicker.

Zusman 2015: prospective, one centre, 279 patients (173 ertapenem, 106
imipenem or meropenem); albumin below 2.5 g/dL and 30-day death, OR 4.6
(2.1-10.1) with ertapenem and 1.2 (0.5-2.7) with imipenem or meropenem;
P = 0.02 for the difference between the two odds ratios (the interaction
term in the model was P = 0.03). Jung 2026: retrospective, three Korean
hospitals, 573 patients with ESBL-producing E. coli or K. pneumoniae
bacteraemia (383 ertapenem, 190 meropenem, imipenem or doripenem),
inverse probability of treatment weighting, albumin as a continuous
variable. Adjusted hazard ratio for 30-day death per 1 g/dL higher
albumin 0.42 (0.15-1.20) with ertapenem and 0.39 (0.14-1.09) with the
comparators; interaction 0.93 (0.20-4.23), P = 0.92. The figure plots
the inverse (per 1 g/dL lower albumin) so that both panels read in the
same direction. Weighted 30-day mortality 6.8% vs 10.3% (P = 0.15).
Limits: retrospective, wide intervals, ICU patients 33% overall, a
low-mortality population; the authors call the result supportive rather
than definitive. It does not prove equivalence in septic shock.

Ackerman 2020 (retrospective, propensity-matched, n = 212): treatment
failure 17.0% with 1 g vs 5.7% with 2 g daily (P = 0.016). Albumin 2.5
g/dL or less, n = 54: 30.4% vs 9.7%, P = 0.078, unadjusted, and the
composite was driven by escalation of therapy more than by death.
Inconclusive for an albumin-specific dose effect; do not say the higher
dose removed the excess failure. Arensman Hannan 2024: every patient
received ceftriaxone 2 g q12h and hypoalbuminaemia was still associated
with lower clinical success (77.8% vs 91.2%, P = 0.038), which a
once-daily trough explanation cannot account for. Shah 2025 (ertapenem
with cefazolin for MSSA bacteraemia) had no comparator drug. Shah 2026
found slower sterilisation with cefazolin too, and cefazolin is itself
roughly 74-86% bound in healthy adults, so it is not a low-binding
control.

Unbound drug and outcome: Moser 2021 measured unbound flucloxacillin.
Higher unbound troughs were seen in patients who died, an association
that disappeared after adjustment, and neurotoxicity rose with the
unbound trough (OR 1.12 per mg/L). So it is not true that no outcome
study measured unbound drug. The narrower statement is the defensible
one: the ertapenem and ceftriaxone cohorts on this slide do not
establish that altered unbound exposure mediates the association between
albumin and outcome. Full table:
hypoalbuminaemia_outcomes_evidence_table.md in the repo.

## Slide 23 · Load appropriately, optimise the maintenance infusion, and reassess clearance and exposure from day 1

*about 1.5 min, clock 25:12*

The whole talk as one pathway, with no fixed 48-hour rule in it.

One: a loading dose now, set by volume and not by the creatinine.

Two: maintenance by prolonged infusion. In septic shock, avoid reducing
a wide-index β-lactam by reflex because of a creatinine that lags. Weigh
early underexposure against the drug’s toxicity and the course of the
kidney.

Three: reassess from the first day, and every day. Returning urine
output prompts a reassessment. So does persistent anuria, which can
justify an earlier reduction; so does a change in renal replacement, or
a new neurological sign. Then adjust, up or down, on something you have
measured.

In red, the exceptions. Narrow-index drugs are measured from the first
dose. For highly bound drugs when albumin is low, interpret total
concentrations with caution.

At the bottom, our simulated patient: a 2-gram load, then 1 gram every 8
hours by prolonged infusion. Her urine returned overnight, she was
reassessed that day, and a measured clearance of 160 took her to 2 grams
every 8 hours. Had she stayed anuric, she would have been reduced
earlier. One simulated patient, not a protocol.

#### Background and if asked

This replaces the earlier 0-48 h timeline, which implied a fixed rule
that the evidence does not support. The patient strip uses my
simulation: at a clearance of 160 mL/min, 2 g q8h over 3 h is the
regimen that keeps the whole of the last interval above the MIC of 2
mg/L. That is above the labelled meropenem dose for most indications;
say so if asked. With Bastida’s published clearance relationship, 1 g
q8h over 3 h after the loading dose was already sufficient at this MIC
(backup slide), which is the reason the escalation is tied to a measured
clearance or concentration and not to the urine output. Urine output is
a prompt to reassess, not a measure of drug clearance.

## Slide 24 · Three fundamental aspects of antibiotic dosing in patients with renal or hepatic dysfunction are changing

*about 0.25 min, clock 25:27*

Three claims to take away. Secure early effective exposure, then
reassess. Estimates of organ function mislead, so measure where you can.
And protein binding is not a constant, so total concentrations can
mislead. Thank you.

## Backup, not numbered · Backup slides

*section divider*

Not presented. Everything below was cut from the longer version or added
as a sensitivity check; use for questions.

## Backup, not numbered · Backup: at the bedside, load, dose the effluent you deliver, and recalculate when CRRT changes

Backup. Six practical points for CRRT; expert opinion from a conference
panel and from me, not trial evidence and not label text. Note the
third: rounding up is for the first days and for wide-index drugs,
because on established RRT higher-than-needed concentrations were more
common than low ones, and cefepime is the exception to the wide margin.
And the fourth: recalculate the regimen when the delivered clearance
changes; that is not the same as giving an extra dose.

#### Background and if asked

These points come from the Contagion Live IDSA 2026 panel (episode 7).
Shields: CRRT is a moving target - patients go on and off, the flow rate
changes - and when between two regimens they always round up, because
CRRT is a risk factor for resistance and failure and these are safe
drugs. Pogue: in early AKI, aggressive resuscitation can reverse kidney
injury quickly, so get the first window right and pull back later if
function stays depressed; cefiderocol also has a labelled dose for
augmented clearance (2 g q6h at CrCl 120 or more). Haidar: clinicians
should defer to the ICU pharmacist on these doses. Both labels say their
CRRT doses are initial doses assuming no residual renal function, to be
tailored as residual function changes. The balance is the RRT nomogram
slide: rounding up is the panel’s and my pragmatic suggestion for
wide-index β-lactams in the first days, not label text; among patients
on established RRT, higher-than-needed concentrations were more common
than low ones, and cefepime is the exception where that matters. Loading
doses are band-specific in the aztreonam-avibactam product information
(1.35/0.45 g at 1-2 L/h; 2/0.67 g at 3-5 L/h), so ‘full loading dose’
means the loading dose for that effluent band. ‘Re-dose when the circuit
changes’ was misleading: the instruction is to recalculate the
maintenance regimen when the delivered clearance changes; a supplemental
dose is justified only when the interruption and the drug exposure call
for it. The “delivered effluent” point is my addition, not the panel’s.

## Backup, not numbered · Measure drug directly: TDM and model-informed precision dosing (MIPD)

Backup. How model-informed precision dosing works: a population model
and covariates give a first dose, a measured concentration updates the
estimate of this patient’s clearance, and the dose is adjusted.

## Backup, not numbered · Backup: measured GFR is reaching the bedside, but not for the patients whose doses are hardest to get right

Backup, if asked what will replace the creatinine. Everything in section
2 comes back to one problem: creatinine is a slow, indirect marker. Here
is what is coming to replace it, read from top to bottom.

Cystatin C is available now. Combined with creatinine it predicted
cefepime clearance best, and a nomogram built on it doubled predicted
target attainment, 76% against 38%, though that is a simulation in 120
patients, and the cohort excluded stage 2 or worse kidney injury, renal
replacement and ECMO. Cystatin C has its own non-GFR determinants,
inflammation and corticosteroids among them, so it is complementary
information, not a reference standard.

Proenkephalin is a newer filtration marker with a point-of-care assay.
Against measured GFR in 1,354 stable and critically ill patients it
matched the best creatinine equation, 83% against 80% within 30%. There
are no dosing data.

Iohexol clearance is the reference method, and a Swedish group showed
that the contrast dose given for a CT can be used to measure GFR in ICU
patients.

The new one is at the bottom: transdermal fluorescence. You inject a
fluorescent tracer, a sensor on the chest reads how fast it disappears,
and in the pivotal study 94% of results were within 30% of
plasma-measured GFR. It was FDA-approved in 2025.

Now read the red column. The device is not approved below 15 or above
120, on dialysis or in anuria, and it has no ICU data. Those exclusions
are exactly augmented clearance and renal replacement therapy. And the
result takes 8 to 24 hours, which is slow when kidney function is
changing by the hour.

So these tools measure better, but none is yet validated for dosing in
the ICU. For now: urinary creatinine clearance, cystatin C, and drug
levels where you have them.

#### Background and if asked

Transdermal GFR (MediBeacon TGFR, Lumitrace/relmapirazin):
first-in-human multicentre study, 74 participants from normal to CKD
stage 4, all Fitzpatrick skin types, r² 0.90 and P30 91.9% against
plasma GFR (Dorshow 2025, JASN). Pivotal study, 182 participants, P30
94% (89-97%); 96% above and 92% below 60 mL/min/1.73 m²; 96% for skin
types I-III and 90% for IV-VI (Dorshow 2026). FDA approval 17 January
2025, next-generation reusable sensor December 2025; academic early
access in the US and China from 2026. FDA review comments worth knowing:
needs an IV line, results in 8-24 hours depending on kidney function,
limited patient movement during baseline, no comparison with cystatin C
presented, and the study population was healthier than expected. All
study authors are MediBeacon employees or affiliates. Proenkephalin
(penKid): Beunders 2023, measured GFR by iohexol or iothalamate; bias
0.5 vs 1.3 mL/min/1.73 m² for CKD-EPI 2021 (P = 0.06), P30 83% vs 80% (P
= 0.13), so equivalent, not superior, to the best creatinine equation.
Martin 2025: about 18,000 measurements in 4,169 ICU patients; predicted
AKI better than creatinine when admission creatinine was normal, but no
measured GFR reference. Cystatin C: Barreto 2025 is a modelling and
simulation study in the same 120-patient BLOOM cohort as Barreto 2023,
not prospectively validated; it also reduced extreme fAUC values (7% vs
20%). Kågedal 2025: 26 ICU patients, mean iohexol GFR 77 mL/min against
urinary creatinine clearance 97; eGFRcr overestimated and eGFRcys
underestimated, attributed to tubular creatinine secretion and increased
cystatin C production. Lin 2026 (BJCP review): cystatin C is
complementary information, not an ICU reference standard; match the
kidney-function metric to the one used in the label or PK model. Not on
the slide: kinetic eGFR (no dosing studies in ICU AKI), and injury
biomarkers such as TIMP-2·IGFBP7, which flag kidney damage but do not
measure filtration and should not be used to set a dose.

## Backup, not numbered · Only unbound drug distributes, acts and is cleared

Backup illustration of why binding matters: only unbound drug
distributes into tissue, reaches the bacteria and is filtered.

## Backup, not numbered · In ICU patients, protein binding spans up to tenfold around the textbook value

Backup. Measured unbound fractions in ICU patients for three highly
bound drugs, against the textbook values. Bars mix interquartile ranges
and full ranges, as each paper reports. The direction differs between
cohorts and assays; what is consistent is that the label value does not
predict the patient.

#### Background and if asked

Section image. Bars mix IQR and range because that is what each paper
reports. The assay matters as well: unbound fraction by ultrafiltration
depends on pH and temperature (Kratzer 2014; Liebchen 2014), and Wong
2013 found that published binding values OVER-predicted unbound
ceftriaxone and flucloxacillin in their cohort. Direction differs
between cohorts and assays; unpredictability is the consistent finding.

## Backup, not numbered · Backup: in the binding-only model, a shorter interval shrinks the albumin effect on the trough (theoretical)

Backup, if asked why 12-hourly dosing or infusion is proposed for highly
bound drugs. The same gram a day given five ways in the binding-only
scenario. As the interval shortens the albumin penalty on the trough
shrinks, and on continuous infusion it disappears. This is a theoretical
illustration; these regimens are not licensed for ertapenem.

#### Background and if asked

Binding-only scenario from the binding slide (unbound fraction 5% to
15%, unbound clearance and tissue volume unchanged). Ratio of the
low-albumin to the normal-albumin unbound trough: 0.19 at q24h, 0.50 at
q12h, 0.66 at q8h, 0.75 at q6h and 1.0 on continuous infusion, where the
two points coincide because with no trough there is nothing for binding
to change. fT\>MIC (0.5 mg/L) goes from 62% and 48% at q24h to 100% and
100% at q6h and on continuous infusion. Unbound AUC is 36.1 mg.h/L in
every arm. The measured half-lives on the debate slide show that real
ICU patients often do not follow the binding-only scenario, so this is
the upper bound of the albumin effect, not its expected size.

## Backup, not numbered · Backup: with the published clearance model the gap is smaller, and 1 g q8h by extended infusion suffices

Backup, if asked how much the simulation depends on my assumptions. The
same patient and the same three kidneys, with my linear clearance
relationship beside the power relationship published by Bastida. The
direction is the same: the table dose spends hours below the MIC in a
recovering kidney. The size is smaller, and the 2-gram escalation is no
longer needed at an MIC of 2.

#### Background and if asked

32_bastida_model_sensitivity.R. Presenter’s model: CL = 2.4 + 0.085 x
CrCl (L/h). Published model (Bastida 2020): CL = 8.35 x
(CrCl/77.1)^0.528 x (MELD/18.7)^-0.547, with MELD set to the cohort
median; V 28.2 L in both. Clearance at CrCl 20 / 100 / 160 mL/min: 4.1 /
10.9 / 16.0 L/h (presenter) against 4.1 / 9.6 / 12.3 L/h (published).
Hours below 2 mg/L in the first 48 h, for no recovery / recovery to
baseline / augmented clearance. Table dose (1 g q12h): 0 / 7.9 / 12.7
against 0 / 5.9 / 9.8. Standard 1 g q8h: 0 / 0.3 / 7.2 against 0 / 0 /
2.6. Loading dose plus 1 g q8h over 3 h: 0 / 0 / 3.3 against 0 / 0 / 0
(lowest trough 2.3 mg/L). Loading dose plus 2 g q8h over 3 h: 0 in every
cell with both. The equation was reconstructed from excerpts of the
publisher’s page because the full text was not accessible; check it
against the PDF before showing this slide. Between-patient variability
in the published model is large (about 43% on clearance), so individual
patients will fall on either side of both lines.

## Backup, not numbered <c2><b7> Backup: few antimicrobials carry a hepatic dose adjustment; for β-lactams, kidney function and albumin matter more

Backup, if asked which antimicrobials need a hepatic adjustment. The
list is short: tigecycline, metronidazole, voriconazole and caspofungin,
each tied to a Child-Pugh class. For β-lactams, aminoglycosides and
vancomycin there is none.

#### Background and if asked

Halilovic & Heintz 2014 reviewed 22 antibiotics with hepatic or mixed
renal-hepatobiliary clearance and found the data sparse; many studies
predate routine Child-Pugh classification. Verbeeck 2008: no endogenous
marker of hepatic clearance exists; Child-Pugh was built to predict
surgical mortality, not drug exposure. Comce 2024 (ceftriaxone,
gentamicin, meropenem, vancomycin): alterations in AUC and clearance
were found, but the evidence does not support specific dosing
recommendations. The point of the table is how short the blue column is.
CHECK each label cell against the current PI/SmPC before presenting.

## Backup, not numbered · Backup: the caspofungin dose reduction for Child-Pugh B is contested, in sepsis without cirrhosis and in cirrhosis

Backup, if asked about echinocandins or Child-Pugh. In septic ICU
patients without cirrhosis the Child-Pugh score reads B for reasons
unrelated to liver function, and Kurland and Martial both recommend not
reducing caspofungin on that basis. For genuine cirrhosis the label and
the pharmacokinetic evidence disagree: Gustot 2018 studied decompensated
Child-Pugh B and C cirrhosis and recommended the full dose regardless of
severity. Present that as a label-versus-PK discrepancy, not as settled.

#### Background and if asked

The trap: Child-Pugh was built from albumin, bilirubin, INR, ascites and
encephalopathy to predict surgical mortality in cirrhosis. In a septic
ICU patient all five move for reasons that have nothing to do with
cirrhosis, so the score reads B - in Kurland 2019, 40 of 46 patients -
and the label then tells you to cut the maintenance dose from 50 to 35
mg. Left panel: in those same patients the score did not correlate with
AUC(0-24) at steady state (r = 0.03, P = 0.84), with clearance (r =
-0.07) or with volume (r = 0.19), while albumin did (r = 0.45, P =
0.005) and in the direction that matters - LOW albumin went with LOW
exposure. So the one component of the score that does track exposure
points the opposite way to the label. Right panel is Martial 2016’s own
Monte Carlo simulation, not ours: at MIC 0.125 the licensed 70/50-70
regimen attained target in 47%, and the label’s Child-Pugh B reduction
to 70/35 in 14%, with median day-14 AUC falling from 105 to 65 mg.h/L.
At MIC 0.03 every regimen reached 100%, so this only bites for the less
susceptible isolates. Say the recommendation as the authors wrote it.
Kurland: the caspofungin dose should not be reduced in critically ill
patients in the absence of cirrhosis, and they advise against using the
Child-Pugh score at all in trauma- or sepsis-induced liver injury.
Martial: do not reduce the maintenance dose in non-cirrhotic ICU
patients when the Child-Pugh B classification is driven by
hypoalbuminaemia, and a 70 mg maintenance dose gives over 90% attainment
up to MIC 0.125. Caveats to concede: 46 and 21 patients and a
preclinical PK/PD target. Genuine cirrhosis: the label reduces the
maintenance dose to 35 mg in Child-Pugh B, but Gustot 2018 (J Antimicrob
Chemother 73:2493; decompensated Child-Pugh B and C cirrhosis, read here
in abstract only) concluded from its PK data and simulations that the
full dose should be given regardless of the severity of cirrhosis,
because the reduction risks underexposure. So the distinction ‘septic
Child-Pugh B, do not reduce; cirrhotic Child-Pugh B, follow the label’
is not settled; describe a discrepancy between the label and the PK
evidence, and do not present either as proven by outcomes. Weakness to
concede: both studies used total caspofungin concentrations. Caspofungin
is about 97% bound, low-extraction and AUC-driven, so by the identity on
the binding-mechanism slide a lower total AUC with low albumin need not
mean a lower unbound AUC. Albumin explained about 20% of the variance in
AUC (r = 0.45).

## Backup, not numbered <c2><b7> Backup: an albumin correction of the phenytoin type fails for β-lactams, and performs poorly even for phenytoin in the ICU

Backup, for “why not a Sheiner-Tozer correction?”. Published binding
mispredicted unbound ceftriaxone and flucloxacillin in ICU patients,
whose binding is saturable, and even for phenytoin the correction
equations performed poorly in the ICU. A population-specific saturable
binding model does work.

#### Background and if asked

The question every pharmacist asks: why not a Sheiner-Tozer correction,
as taught for phenytoin? Three answers. (1) The equation assumes linear
binding to one site with albumin as the only variable. Wong 2013 (ICU, 7
β-lactams): unbound concentrations predicted from published binding were
biased by +83.3% (over-prediction of unbound drug) for ceftriaxone,
+56.8% for flucloxacillin, +25% for benzylpenicillin and -12.1% for
meropenem; total and unbound were linearly related for every drug EXCEPT
ceftriaxone and flucloxacillin, whose binding is saturable. (2) Even the
textbook case fails in our patients: Cheng 2016 found albumin explained
9% and total phenytoin 53% of the variance in free phenytoin, and all
equations performed poorly in critical care; Parikh 2018 tested four
equations in a medical ICU, R² \< 0.4 for all, biased and imprecise. ter
Heine 2019 showed phenytoin binding itself is concentration-dependent; a
mechanistic non-linear model beat Winter-Tozer in 4 of 5 external
datasets. (3) What does work is a binding model built in the right
population with albumin AND concentration as covariates (Gijsen 2021 for
ceftriaxone) - that is model-informed dosing, not a bedside formula.
Practical message: for highly bound drugs in hypoalbuminaemic ICU
patients, measure the unbound concentration or use a validated
saturable-binding model; do not divide by a textbook fraction and do not
apply a Sheiner-Tozer-style correction. Antifungals: voriconazole (~58%
bound) and posaconazole (~98%) have the same problem and even fewer
data.

## Backup, not numbered · Backup: in these simulations, extended and continuous infusion match at 50% fT\>MIC; stricter targets separate them

Backup slide, only if asked whether continuous infusion beats extended
infusion, or why pooled and single trials differ. It offers one possible
pharmacokinetic explanation, not the explanation.

Short answer, for these simulated regimens at an MIC of 2 mg/L: at a 50%
fT\>MIC target, every prolonged regimen gets there; they only separate
at the strict 100% target, and that is a trough effect. Giving the same
daily dose every 6 instead of every 8 hours recovers most of the gap.
The trials compared prolonged with bolus infusion, and that is the only
claim the evidence supports.

#### Background and if asked

Pull this up if anyone asks whether continuous infusion is really better
than a 3-4 h extended infusion - many published comparisons find them
equivalent, and this slide shows why. All four arms deliver the same 3
g/day; 20,000 simulated patients per cell; MIC 2 mg/L. At 50% fT\>MIC
all three prolonged regimens reach 99-100% in both clearance strata: no
difference. The separation appears only at 100% fT\>MIC (typical
clearance 75 / 89 / 98 / 100%; high clearance 11 / 24 / 54 / 100% for
q8h bolus, q8h 3-h, q6h 3-h, continuous) and is extreme at 100%
fT\>4xMIC. The mechanism is the trough, not the infusion mode:
meropenem’s half-life is 2.3 h at typical clearance and 1.2 h at
augmented clearance, so an 8-hour interval leaves nothing at the trough,
and a target defined on the trough necessarily favours an infusion with
no trough. At the same daily dose, moving from q8h to q6h recovers most
of the gap. Conclusion to state plainly: the evidence supports PROLONGED
versus bolus infusion, which is what the trials randomised; it does not
support continuous over extended infusion, and this simulation should
not be used to claim it.

## Backup, not numbered · References

Reference list; not presented. Leave it up during questions if someone
wants a source.
