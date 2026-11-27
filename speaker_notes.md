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
liver are failing? I will stay mostly with the β-lactams, and I will say
each time whether the evidence is a randomised trial, a cohort, or my
own simulation.

Timing guide: about 26 minutes at the pace in these notes (24 numbered
slides: 19 content slides, the title, three section dividers and the
closing slide), for a 30-minute slot. If you are running late, the
slides to skip are the cirrhosis GFR slide, the measured-GFR slide and
the TDM trials slide, which saves about 4 minutes; say their titles and
move on. Everything cut from the 43-minute version is in the backup
section after the take-home slide.

## Slide 2 · Three fundamental aspects of antibiotic dosing in patients with renal or hepatic dysfunction are changing

*about 0.75 min, clock 1:15*

Three changes in how we dose, and each section of the talk defends one.

First: dose for the infection first. In the first one or two days the
bigger risk for a septic patient is under-dosing, not toxicity.

Second: our estimates of organ function mislead. The creatinine lags,
the equations miss the individual, and Child-Pugh was never built for
dosing. Measuring is the rational answer, and I will be honest that it
is not yet a proven one.

Third: protein binding is not a constant, and for once-daily, highly
bound drugs the patient pays for that at the trough.

These three images come back at the end.

#### Background and if asked

Mapping slide. The same three images return at the end, and each section
opens with its image.

## Slide 3 · 1 · Dose for the infection first, toxicity avoidance later

*about 0.1 min, clock 1:21 · section divider*

First claim: dose for the infection first.

## Slide 4 · A patient: septic shock, cirrhosis, creatinine 2.1 mg/dL

*about 0.75 min, clock 2:06*

One patient, and she stays with us to the end.

She is 58, alcohol-related cirrhosis, Child-Pugh B, albumin 2.2. Septic
shock from secondary peritonitis. Creatinine 2.1 against a baseline of
0.8, and no urine for six hours.

Meropenem is ordered and the renal dosing table proposes 1 gram every 12
hours. Who would sign that order? Most of us, because the table says so.

## Slide 5 · A dose fixed on the admission creatinine under-doses her as the kidneys recover

*about 3 min, clock 5:06 · 6 clicks to build*

This is a simulation of that patient, not data. The first builds show
her if the kidneys recover fast; the last build shows what happens if
they do not.

\[Click through the first six builds.\] At hour 12 the table dose looks
perfect: the whole interval is above the MIC and she is still almost
anuric. Hour 24: her urine came back overnight and her measured
clearance is already about 117 mL/min. But the morning creatinine is
still 2.0, Cockcroft-Gault reads 40, and the table says keep going.
Nobody at the bedside is wrong. The number everyone is looking at
describes yesterday’s kidney.

From hour 24 to 36 she is above the MIC for half the interval; from 36
to 48, 44%. The creatinine only normalises on day 3, after the
under-dosing has happened.

\[Last build.\] But I chose that kidney. At the first dose you cannot
know which one she has, so here are three, one per row, with the table
dose in the red column and the ordinary unreduced dose, 1 gram every 8
hours, in the blue. Top row: the kidney never recovers. Both doses keep
her above the MIC; the standard dose gives troughs of about 17 mg/L
instead of 8, more than she needs but far under the toxicity threshold.
Middle row: she recovers to her baseline, and the table dose leaves her
8 hours below the MIC. Bottom row: augmented clearance, 13 hours below
the MIC on the table dose, and 7 hours even on the standard dose. Hold
that last cell; we come back to it.

So the two errors do not cost the same. Over-dosing meropenem for 48
hours in a kidney that stays injured is a modest cost. Under-dosing in a
kidney that recovers is a real one. And the signal that arrives on time
is the urine output, not the creatinine.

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
only reads 0.5 on the morning of day 3, by which time the under-dosing
is over and done.

If asked what she should have had: the trigger was the urine output, not
the creatinine. The same gram given q8h as a 30-minute infusion takes
the last interval from 44% to 56%, q8h over 3 h to 79%, and 2 g q8h over
3 h reaches 100%.

Last build, three trajectories (30_aki_three_trajectories.R; same
meropenem model, plateau 20, 100 or 160 mL/min), table dose 1 g q12h
against the unreduced standard dose 1 g q8h, both as 30-minute infusions
with no loading dose; extended infusion is deliberately left out here
and returns in the table before the prolonged-infusion slide. No
recovery: trough at 48 h 17 mg/L vs 8 mg/L, neither ever below MIC; 45
mg/L is the trough toxicity threshold used in SMARRT, from retrospective
data. This applies to meropenem, not cefepime. Recovery to baseline: 8 h
below MIC on the table dose, 0.3 h on the standard dose (the last trough
is 1.9 mg/L). Augmented clearance: 13 h vs 7 h. If challenged. Builds
1-6 are the unfavourable corner on purpose: an anuric Child-Pugh B
patient reaching 117 mL/min by hour 24 is optimistic for cirrhosis,
where AKI often persists, and peritonitis isolates usually have
meropenem MICs far below the 2 mg/L breakpoint, so time below the real
MIC is shorter than drawn. The honest framing is the asymmetry of the
two errors: under-dosing if she recovers is costly, full-dose meropenem
for 48 hours if she does not is cheap. Note also that the fix is not
simply the unreduced dose: at a clearance of 160 even 1 g q8h over 3 h
covers only 79% of the last interval, so the dose has to follow the
urine output upward. One deterministic patient, no between-patient
variability, and the trajectory is mine. The plateau drives the headline
number: the slide uses 160 mL/min and the last interval is 44%; at 130
it is 52%, at 190 it is 38%. Concede that and keep the structural point,
which does not depend on the exact plateau - a dose fixed on the
admission creatinine is a dose fixed on the worst kidney function the
patient will have.

## Slide 6 · More than half of the acute kidney injury present when infection is diagnosed resolves within 48 hours

*about 1 min, clock 6:06*

It is common. From Crass 2019: kidney injury is already present at
diagnosis in about one in four pneumonias and one in five abdominal or
urinary infections.

On the right, the number to remember: of 100 patients with kidney injury
at diagnosis, 57 have recovered by 48 hours.

Dosing tables come from stable chronic kidney disease. Our patients have
unstable kidney function that usually improves. Cut the dose on day 1
and more than half the time you have cut it for a kidney injury that is
gone by day 3.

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

## Slide 7 · At CrCl 30–50 mL/min, β-lactam dose reductions were followed by lower cure: a signal, not proof

*about 1.25 min, clock 7:21*

Two kinds of signal, both weak, both pointing the same way.

On the left, the registration trials. The ceftolozane-tazobactam and
ceftazidime-avibactam labels both carry a precaution: in intra-abdominal
infection, cure was under 50% in patients with a baseline creatinine
clearance of 30 to 50, against about 70% with meropenem. Look at the
error bars: these are subgroups of 36 and 66 patients. And meropenem was
dose-reduced in these patients too, so the contrast is how deeply the
dose was cut. For ceftazidime-avibactam the cut was deep enough that the
label dose was later revised upward.

On the right, one cohort: later adjustment, lower in-hospital mortality,
hazard ratio 0.59. Observational, and late adjusters have to survive
long enough to be adjusted late.

So: an association, not proof. But nothing here supports early reduction
of a wide-index β-lactam.

Transition: if not a reduced dose, then what?

#### Background and if asked

Association, not proof. Both FDA labels carry a precaution that cIAI
cure was lower at CrCl 30-50 mL/min: ceftolozane/tazobactam 47.8%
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
high risk of bias. Aldardeer 2024: prospective observational, 84 early
vs 140 late adjusters, HR 0.588 (0.355-0.974); immortal-time bias is the
obvious objection. Wide-therapeutic-index drugs only.

## Slide 8 · A loading dose and extended infusion close the gap; with augmented clearance she needs 2 g

*about 1 min, clock 8:21*

The same table as before, with two columns added. On the left, what you
have seen: the table dose, and the standard gram every 8 hours, which
still left her 7 hours below the MIC when her clearance became
augmented.

In the box: a 2-gram loading dose, then the same gram every 8 hours
given over 3 hours. Same daily dose, and the gap shrinks from 7 hours to
3. Give 2 grams every 8 hours over 3 hours and it closes.

Now look at the top right cell, in amber. If her kidney had not
recovered, 2 grams every 8 hours would take her trough to 40 mg/L, close
to the toxicity threshold. So the higher dose is for the patient whose
urine has come back, not for everyone on day 1. Load, extend the
infusion, and let the urine output decide between 1 and 2 grams.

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
the labelled meropenem dose for most indications.

## Slide 9 · Prolonged infusion after a loading dose lowers mortality in pooled trials; the two largest single trials were neutral

*about 1.5 min, clock 9:51*

The trials tested the same idea: a loading dose, then a prolonged
infusion.

The two largest single trials, MERCY and BLING III, were neutral; BLING
III just missed, P = 0.08. The two pooled estimates below them include
those trials, so read them as the summary, not as two more independent
results: relative risk about 0.86 to 0.91. Surviving Sepsis 2026 makes a
strong recommendation for prolonged infusion after a loading dose.

Ignore the small panel on the right unless someone asks; it is our
simulation of why the benefit concentrates in patients with high
clearance.

Transition: the loading dose matters most in exactly our patient.

#### Background and if asked

How to dose in the first 48 h: a full loading dose, then prolonged
infusion. MERCY (n = 607): RR 0.96 (0.81-1.13). BLING III (n = 7,031):
90-day mortality 24.9% vs 26.8%, OR 0.91 (0.81-1.01), P = 0.08; clinical
cure 55.7% vs 50.0%. Meta-analysis of 18 RCTs (n = 9,108): RR 0.86 (95%
CrI 0.72-0.98). 2026 focused update: 28 RCTs, RR 0.91 (0.85-0.97).
Surviving Sepsis 2026: strong recommendation, moderate certainty,
prolonged infusion for maintenance after a loading dose. Note the mixed
effect measures (OR for BLING III), and that both meta-analyses contain
MERCY and BLING III, so the four rows are not independent evidence. The
inset is OUR simulation, not data, and it needs one honest caveat if
anyone asks whether continuous really beats extended infusion. All four
arms deliver 3 g/day. At MIC 2 and the stringent 100% fT\>MIC target:
typical clearance 75% (q8h bolus) / 89% (q8h 3-h) / 98% (q6h 3-h) / 100%
(CI); high clearance 11% / 24% / 54% / 100%. But at 50% fT\>MIC every
prolonged regimen reaches 99-100% in both strata, and at the SAME daily
dose moving from q8h to q6h recovers most of the gap. So the apparent
superiority of continuous infusion is a TROUGH phenomenon driven by the
stringent target and the long interval - meropenem’s half-life at
augmented clearance is about 1.2 h, so an 8-hour interval leaves no
trough - not a property of the infusion mode as such. That is why
published extended-versus-continuous comparisons using 50-60% fT\>MIC,
or q6h dosing, find little or no difference. The defensible claim, and
the one the trials randomised, is PROLONGED (extended or continuous)
versus bolus; do not claim continuous over extended from this figure. It
explains why a pooled effect can coexist with neutral trials in mixed
populations.

## Slide 10 · Liver failure enlarges the distribution volume: without a loading dose, day-1 exposure falls short

*about 1 min, clock 10:51*

In acute-on-chronic liver failure, ascites and fluid enlarge the
distribution volume. Grensemann studied meropenem in patients on
continuous haemodialysis, with and without liver failure. With 1 gram
every 8 hours as a short infusion, 18% of the liver-failure patients
reached the target on day 1. A 2-gram loading dose followed by prolonged
infusion brought that above 90%.

It is 19 patients and a simulation, so treat the size of the effect
loosely. The direction is pharmacology: the loading dose is set by
volume, and her volume is large.

For our patient: 2 grams as a load, whatever the creatinine says.

Transition: so is there any downside to giving more? Yes.

#### Background and if asked

This slide carries the loading-dose message. Grensemann 2020: 19
patients on continuous haemodialysis, 8 with ACLF; peripheral volume
38.6 vs 19.7 L (P = 0.05); Monte Carlo simulation from a small cohort;
the intervention is a bundle (load plus prolonged infusion), so the load
cannot be isolated. Day-1 PTA for 100% fT \> 8 mg/L: 18% vs 48% with 1 g
q8h short infusion; 94% vs 91% with a 2 g loading dose plus 1 g q8h
prolonged infusion. Bastida 2020 (n = 54): ACLF affected V; creatinine
clearance and MELD affected clearance. Bartoletti 2019 (n = 119,
observational): continuous/extended infusion 30-day mortality 16% vs
36%; adjusted HR 0.41. Our patient: Child-Pugh B with ascites and low
albumin, so a full loading dose regardless of the creatinine.

## Slide 11 · In kidney failure, overexposure is measurable harm: cefepime neurotoxicity tracks the trough concentration

*about 1.25 min, clock 12:06*

This is the counterweight. ‘Dose for the infection first’ is about the
first 48 hours. It does not license sustained overexposure once kidney
failure persists.

Cefepime is the clearest example. In Boschung-Pasquier, neurotoxicity
tracked the trough: no case below about 8 mg/L, every patient above 38.
It appears a median of four days into therapy, late enough to be called
sepsis-associated delirium, and improves within about two days of
stopping.

Take-home: day 1, give enough. From day 3, if the kidney has not
recovered, reduce, and reduce cefepime first.

Transition: which raises the second claim. How do we know what the
kidney is doing?

#### Background and if asked

The counterweight: the first-48-h argument is not a licence for
sustained overexposure. Medians and IQRs as reported; patient-level data
are not public, so no points are drawn. Boschung-Pasquier 2020 (n = 319
with troughs): neurotoxicity in 23.2%; eGFR 35 vs 82 mL/min/1.73 m² in
those with vs without neurotoxicity; 6.3 (4.1-8.6) vs 21.6 (17.0-28.6)
mg/L; none below 7.7, all above 38.1. ACORN (n = 2,511): cefepime vs
piperacillin-tazobactam, no difference in AKI or death (OR 0.95,
0.80-1.13); fewer days alive and free of delirium and coma with cefepime
(OR 0.79, 0.65-0.95). Time course, if asked: Payne 2017 (systematic
review, 37 reports, 135 patients; median age 69, renal dysfunction in
80%, ICU in 81%) found neurotoxicity a median of 4 days (IQR 2-6) after
starting cefepime - late enough that it is usually attributed to the
sepsis or to ICU delirium rather than to the drug - and clinical
improvement a median of 2 days (IQR 1-3) after the intervention, which
in 81% of cases was simply stopping the drug. All 135 had altered mental
status; reduced consciousness 47%, myoclonus 42%, confusion 42%,
seizures 13%; every one of the 98 patients who had an EEG had
abnormalities, a quarter of them non-convulsive status epilepticus. 26%
occurred on doses appropriate for renal function, so a correct dose does
not exclude it. 87% survived and 89% improved once the drug was stopped.
Deliberately cefepime-only; vancomycin and aminoglycoside toxicity
belong to the narrow-index exception at the end.

## Slide 12 · 2 · Estimates mislead: measure where you can

*about 0.1 min, clock 12:12 · section divider*

Second claim: our estimates of organ function mislead.

## Slide 13 · Creatinine-based equations get the average right and the individual patient wrong in critical illness

*about 1.25 min, clock 13:27*

Baptista’s ICU cohort, redrawn: 54 patients with a normal creatinine and
more than 600 paired eight-hour urine collections.

On average the equations were right: mean measured clearance 135.5,
Cockcroft-Gault 135.7. In the individual patient they were not: the
correlation was 0.2 and the limits of agreement about plus or minus 80%.

So an estimated clearance tells you about the average ICU patient, not
the one in the bed. Measured urinary clearance and cystatin C are
better. I present them as better, not as the answer.

Transition: one group the creatinine cannot see at all.

#### Background and if asked

Baptista 2014 (54 ICU patients with normal creatinine, 644 paired 8-h
urinary clearances; 12 nested cut-off subgroups): no difference in means
(8-h CrCl 135.5 vs CG 135.7), but R = 0.2 and all equations
underestimated when measured CrCl \>120 and overestimated when \<120.
Carlier 2015 (inulin reference, n = 68): creatinine equations biased and
imprecise; measured urinary CrCl overestimated GFR; cystatin C equations
unbiased but still imprecise. Barreto 2023: eGFRcr-cysC was the best
predictor of cefepime clearance (n = 120). Hanna 2023 (n = 1,869 cancer
patients): eGFRcys \>30% lower than eGFRcr in 29%; vancomycin \>30 mg/L
24% vs 9%, adjusted OR 2.59 (1.08-7.03). Present measured CrCl and
cystatin C as better, not as the answer. Statistical caveat, concede it
if raised: stratifying by the measured value, which is itself noisy,
guarantees that estimates look too low in the top strata and too high in
the bottom ones (regression to the mean). So do not lean on the
“direction” of the error from the left panel; the defensible findings
are the correlation of 0.2 and the limits of agreement. The reference
here is an 8-h urinary clearance, which Carlier showed overestimates
inulin GFR.

## Slide 14 · In cirrhosis, GFR equations overestimate once the true value falls below 60: by 10 to 22 mL/min

*about 1 min, clock 14:27*

In cirrhosis, muscle mass is low and creatinine production falls, so
creatinine overstates kidney function.

This meta-analysis looked at the subgroup that matters: true GFR below
60. Every equation overestimated, by 10 to 22 mL/min. At the bedside: a
true GFR of 30 is reported as 40 to 50. That is the number a nomogram
uses for vancomycin or an aminoglycoside, and it is how narrow-index
drugs get overdosed in cirrhosis.

Practical line: in decompensated cirrhosis, do not dose a narrow-index
drug on a creatinine equation. Use cystatin C if you have it, and drug
levels.

Transition: so what is coming to replace the creatinine?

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
equation as the solution. Say the consequence aloud: a true GFR of 30 is
reported as 40 to 52 depending on the equation, and that is the number a
nomogram or a pharmacy system uses to pick an aminoglycoside or
vancomycin dose. Ascites alone adds about +8.3. Practical line: in
decompensated cirrhosis with suspected kidney dysfunction, do not dose
narrow-index drugs on a creatinine equation; cystatin C and drug levels
are the usable tools, and use HRS-AKI terminology from the 2024 ADQI-ICA
consensus. Be careful recommending a timed urine collection here:
tubular secretion of creatinine rises as GFR falls, so measured urinary
clearance also overestimates true GFR in cirrhosis. Two caveats on the
figure: the below-60 subset is only 6 studies and 467 patients, and
selecting patients on a low measured GFR inflates the apparent
overestimate somewhat (regression to the mean). The 10-22 range runs
from the least biased single equation to the pooled estimate.

## Slide 15 · Four in ten ICU patients have augmented renal clearance, and it predicts sub-target β-lactam troughs

*about 1 min, clock 15:27*

Augmented renal clearance is a creatinine clearance above about 130,
present in roughly four in ten ICU patients: young, trauma, sepsis after
resuscitation.

On the right, Udy’s cohort on standard doses: four in ten troughs were
below the MIC and seven in ten below four times the MIC, and a clearance
above 130 was the predictor. EXPAT and Wong 2018 agree: about 2.5 times
the odds of missing target.

This is the patient a creatinine-based estimate cannot see, because the
creatinine is ‘normal’. It is where our patient was heading at hour 24.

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

## Slide 16 · Measured GFR is reaching the bedside, but not yet for the patients whose doses are hardest to get right

*about 1.5 min, clock 16:57*

Everything in this section comes back to one problem: creatinine is a
slow, indirect marker. Here is what is coming to replace it, read from
top to bottom.

Cystatin C is available now. Combined with creatinine it predicted
cefepime clearance best, and a nomogram built on it doubled predicted
target attainment, 76% against 38%, though that is a simulation in 120
patients. In the ICU it errs the other way from creatinine: it
underestimates.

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
are exactly augmented clearance, which we have just seen, and renal
replacement therapy, which is coming shortly. And the result takes 8 to
24 hours, which is too slow for the first-48-hour window.

So these tools measure better, but none is yet validated for dosing in
the ICU. For now: urinary creatinine clearance, cystatin C, and drug
levels where you have them.

Transition: the other way to measure is to measure the drug itself.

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

## Slide 17 · During renal replacement therapy (RRT), urine output and RRT intensity set the dose

*about 1.25 min, clock 18:12*

The SMARRT nomogram for meropenem: 300 patients on renal replacement in
22 ICUs, redrawn from Roberts 2025.

Only two things change the dose: urine output and RRT intensity, and
only when you aim at the higher target. For the standard target, 1 to
1.5 grams a day by continuous infusion is enough in every cell. For the
higher target, 2 grams if the patient is anuric, 3 grams once urine
output returns.

The red line is the message. The median dose actually prescribed was 3
grams a day and nearly one in five patients had troughs above 20 mg/L.
On RRT the risk has inverted: these patients are more often overexposed
than underexposed.

Transition: for the newer agents, the same idea is now written into the
labels.

#### Background and if asked

SMARRT, 300 patients, 22 ICUs, 12 countries; population PK models
externally validated (mean prediction error -5.2% for meropenem), then
Monte Carlo simulation. Read the grid: only two variables move the
dose - urine output and RRT intensity - and only when you aim at the
higher target. For the standard target (unbound steady state \>= 2 mg/L,
i.e. 100% fT\>MIC and 4xMIC for Enterobacterales) the answer is 1-1.5
g/day by continuous infusion in EVERY cell. The higher target (\>= 4-8
mg/L, empirical or 4xMIC for Pseudomonas) needs 2 g if anuric on CRRT, 3
g once urine output reaches 500 mL/24 h or SLED is long and intense, up
to 3-4 g. All after a 1 g loading dose over 30 min; all as continuous
infusion, which in every simulated scenario reached target with a LOWER
daily dose than short infusion. The message for an ICU audience is the
red line: the median dose actually prescribed in this cohort was 3
g/day, 18.5% had troughs above 20 mg/L and 1.5% above the 45 mg/L
toxicity threshold, while only 1.3% were below the breakpoint. On RRT
the risk has inverted - these patients are over-exposed, not
under-exposed. Caveats: observational PK, no clinical outcomes, and the
authors note the toxicity thresholds come from retrospective data. The
piperacillin/tazobactam nomogram is Table 3 of the same paper (6 g/0.725
g-8 g/1 g per day CI standard; up to 16/2 g for the higher target).
Earlier SMARRT report (Roberts 2021) gives the trough distributions:
failure to reach the lower target in 4% meropenem, 4% piperacillin, 55%
vancomycin; the higher target in 26%, 36% and 72%. The six CRRT bedside
rules are a backup slide.

## Slide 18 · On CRRT the effluent flow rate replaces the creatinine clearance: newer labels now dose by it

*about 1.5 min, clock 19:42*

On CRRT the filter is the kidney, and its clearance is the effluent flow
rate times the sieving coefficient. The right panel shows that for
β-lactams the coefficient is close to 1: they pass the filter freely.
Micafungin, more than 99% bound, is barely removed.

So the effluent rate plays the part of the creatinine clearance. The
cefiderocol label was the first to dose by it: four bands, from 1.5
grams every 12 hours at 2 L/h or less up to 2 grams every 8 hours above
4 L/h, which is the full normal dose. The European aztreonam-avibactam
label has a similar table, with a gap between 2 and 3 L/h. The other two
panels are ex vivo proposals, not label text.

Look at the shape, not the numbers: the dose climbs with the effluent
rate, back toward the normal dose. A patient on high-flow CRRT does not
have kidney failure in the pharmacokinetic sense. Give the full loading
dose, and re-dose when the circuit changes.

Transition: so far, organ function. The third claim is about the drug
itself: how much of it is free.

#### Background and if asked

The previous slide said RRT intensity sets the dose; this is the same
idea made operational. For a freely filtered drug the filter’s clearance
is the sieving (CVVH) or saturation (CVVHD) coefficient times the
effluent rate, and the coefficient is close to the unbound fraction.
Every ex vivo study from the Hartford group finds the same thing:
effluent rate is the main driver, and mode, filter type and dilution
point barely move the dose. Cefiderocol was the first label to say so:
in vitro CRRT clearance 0.497 + 0.655 x effluent (L/h), mean coefficient
0.90, and four dose bands from 1.5 g q12h at 2 L/h or less to 2 g q8h at
4.1 L/h or more, chosen to reproduce the exposure of 2 g q8h without
CRRT. Fouad 2024 checked it prospectively in 14 CVVHDF patients at
2.08-5.06 L/h: all reached 100% fT\>MIC up to 8 mg/L, daily AUC 1444
mg.h/L, as in phase 3. Effluent means everything that leaves the
circuit: ultrafiltrate in CVVH, dialysate in CVVHD, both in CVVHDF,
including net fluid removal.

Aztreonam-avibactam: on the panel, Shields said there are no labelled
CRRT doses and described ex vivo data from IDWeek (0.9 g q8h at 3 L/h or
less, 1 g q6h above, loading dose still needed). That is true of the US
label (revised 6/2026), but the EU SmPC already has a CRRT table built
on ex vivo work: 1-2 L/h, loading 1.35/0.45 g then 0.675/0.225 g q8h
(0.9 g combined, the panel’s number); 3-5 L/h, loading 2/0.67 g then
0.75/0.25 g q6h (1 g combined). The SmPC leaves 2-3 L/h uncovered, and
the panel put the cut-off at 3 L/h; in that gap, take the higher band.
Sulbactam-durlobactam (1 g/1 g q8h below 3 L/h, q6h at 3-5) and
cefepime-taniborbactam (1 g/0.25 g q8h below 3.5 L/h, 2 g/0.5 g q8h at
3.5 or more) are ex vivo proposals, not label text.

If asked why meropenem in SMARRT barely moved with intensity: at the
standard target the dose was 1-1.5 g/day in every cell; the effluent
signal appears at the higher target, and meropenem keeps meaningful
non-renal clearance. The relationship is the same; the margin is wider.
Micafungin is the counter-example: coefficient below 0.01, so no CRRT
adjustment.

## Backup, not numbered · At the bedside: load in full, dose the effluent you deliver, round up, and re-dose when CRRT changes

Backup. Six practical rules for CRRT; expert opinion from a conference
panel, not trial evidence. Note the third: rounding up is for the first
days and for wide-index drugs, because SMARRT found over-exposure the
commoner error on established RRT and cefepime is the exception to the
wide margin.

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
tailored as residual function changes. The balance is the previous
SMARRT slide: rounding up is for wide-index β-lactams in the first
window; patients on RRT for days are more often over-exposed than
under-exposed, and cefepime is the exception where that matters. The
“delivered effluent” point is my addition, not the panel’s.

## Backup, not numbered · Measure drug directly: TDM and model-informed precision dosing (MIPD)

Backup. How model-informed precision dosing works: a population model
and covariates give a first dose, a measured concentration updates the
estimate of this patient’s clearance, and the dose is adjusted.

## Slide 19 · Three randomised trials of TDM-guided dosing: no clinical outcome improved, and β-lactam target attainment rose in only one

*about 1.25 min, clock 20:57*

Three randomised trials. Compare the arms within each trial, because
each used a different target.

TARGET, piperacillin-tazobactam: attainment more than doubled, 15 to
37%. Right Dose, Right Now: 3 to 69%, but that is ciprofloxacin; the
β-lactams did not move. DOLPHIN, on day 3: no change.

None improved a clinical outcome, and none was designed around survival:
TARGET’s primary endpoint was organ dysfunction, DOLPHIN’s was ICU stay,
and Right Dose, Right Now’s was target attainment itself. Mortality was
a secondary outcome in all three, with no significant difference. The
meta-analysis in the footnote, eleven studies but seven of them
retrospective cohorts, does show better clinical and microbiological
cure with TDM, but again no effect on mortality. Surviving Sepsis 2026
suggests TDM case by case, on very low certainty evidence.

So I will not tell you that measuring is proven. My reading is that day
3 is late, the populations were unselected, and, which is the third
claim, almost all of them measured total rather than unbound drug. The
candidates for benefit are augmented clearance, renal replacement
therapy and the highly bound drugs.

Transition: renal replacement therapy is where the case for measuring is
strongest.

#### Background and if asked

Measuring is rational but unproven; say so, because the section title
invites the challenge. TARGET was underpowered for mortality (28-day
21.6% vs 25.8%, RR 0.8, 95% CI 0.5-1.3, p = 0.44), which is the fair
reply to “no benefit”. Targets differ between trials; compare arms
within a trial. TARGET: 14.6% to 37.3%, SOFA unchanged. Right Dose,
Right Now: ciprofloxacin 3% to 69%; attainment did not improve for
vancomycin, meropenem or ceftriaxone; clinical endpoints unchanged.
DOLPHIN (primary endpoint ICU length of stay): attainment pooled across
β-lactams and ciprofloxacin (about 30% of the cohort received
ciprofloxacin), 55.6% vs 60.9% at day 1 (before the intervention could
act), 59.5% vs 60.4% at day 3, 60% vs 50% at day 5, none significant;
the main paper does not report β-lactam attainment by arm. ICU stay IRR
1.16 (0.96-1.41); β-lactam subgroup IRR 1.20 (0.96-1.52). Mortality
numerically higher with MIPD, none significant: ICU 21.7% vs 18.1%,
28-day 26.5% vs 24.6% (adjusted OR 1.04, 0.65-1.66), hospital 28.0% vs
25.6%, 6-month 36.5% vs 32.2%. Surviving Sepsis 2026: TDM suggested case
by case (conditional, very low certainty). Exposure changed but outcome
did not, so either the targets, the timing (day 3 is late) or the
populations were wrong. Candidates for benefit: augmented clearance,
RRT, highly bound drugs, toxicity risk. And one more reason, which is
section 3: most of these trials measured TOTAL concentrations.

## Slide 20 · 3 · Protein binding is not a constant

*about 0.1 min, clock 21:03 · section divider*

Third claim: protein binding is not a constant. Only unbound drug is
active, and sepsis lowers albumin, so the unbound fraction in your
patient is not the one in the textbook.

## Backup, not numbered · Only unbound drug distributes, acts and is cleared

Backup illustration of why binding matters: only unbound drug
distributes into tissue, reaches the bacteria and is filtered.

## Slide 21 · Low albumin empties the trough and leaves the average: shorten the interval, or avoid the once-daily highly bound drug

*about 2 min, clock 23:03*

This is a simulation, but the core of it is algebra.

For a highly bound, low-extraction drug like ertapenem, when albumin
falls the unbound fraction rises and clearance rises by the same factor.
So the unbound AUC, the average exposure, does not change. That is the
classical argument that binding changes do not matter, and for an
AUC-driven drug it is right.

For a time-dependent drug it is not. The unbound concentration falls
faster, and the whole loss lands on the trough. At 1 gram once daily the
unbound trough falls five-fold.

Right panel, the actionable part: the same gram a day given five ways.
As the interval shortens the albumin penalty shrinks, and on continuous
infusion it disappears, because there is no trough left to lose.

In practice nobody gives ertapenem six-hourly. The usable consequences
are: meropenem rather than ertapenem in a hypoalbuminaemic critically
ill patient, which is IDSA guidance, and 2 grams rather than 1 of
ceftriaxone.

Transition: does this show up in outcomes?

#### Background and if asked

This is the pharmacology behind the cohorts on the next slide, and it is
worth stating as an identity rather than an opinion. For a restrictively
cleared, low-extraction drug the unbound intrinsic clearance belongs to
the kidney, not to the albumin. So when binding falls, clearance rises
by exactly the same factor as the unbound fraction, and the unbound
AUC - dose divided by unbound intrinsic clearance - does not move at
all. In the simulation it is 36.1 mg.h/L and an average of 1.50 mg/L in
every arm, identical to three figures, whatever the albumin and whatever
the interval. Nothing is lost on average.

What does move is the volume, which also rises with the unbound
fraction, so the unbound curve decays faster: half-life 4.0 h becomes
2.7 h. The whole loss lands on the trough. At 1 g once daily the unbound
trough falls five-fold, 0.10 to 0.02 mg/L, and fT\>MIC falls from 62% to
48%.

The right-hand panel is the actionable part. The same gram a day, given
five ways: as the interval shortens the albumin penalty shrinks - trough
ratio 0.19 at q24h, 0.50 at q12h, 0.66 at q8h, 0.75 at q6h - and at
continuous infusion it is exactly 1.0, the two points sit on top of each
other, because with no trough there is nothing left for binding to take.
fT\>MIC goes from 62/48% at q24h to 100/100% at q6h and on continuous
infusion.

Say the three clinical consequences. One: this is why hypoalbuminaemia
is a problem for the once-daily highly bound drugs, ertapenem 1 g and
ceftriaxone 1 g, and much less for anything given six-hourly or by
infusion. Two: Ackerman 2020 is consistent with the mechanism
(observational, so not confirmation) - going from 1 g to 2 g of
ceftriaxone removed the excess failure in the hypoalbuminaemic subgroup,
30.4% down to 9.7%. Three: IDSA 2024 prefers meropenem over ertapenem in
hypoalbuminaemic critically ill patients on exactly this reasoning.

And the honest gap, which belongs on this slide rather than buried: no
outcome study has measured unbound drug. Every cohort on the next slide
inferred the mechanism you have just seen simulated. That is the study
still to be done.

If challenged: one deterministic patient, parameters chosen so that the
normal-albumin case reproduces ertapenem’s textbook 4 h half-life; the
5% to 15% shift in unbound fraction is conservative: Liebchen 2014
measured 31-54% unbound ertapenem in ICU patients (backup slide), which
would empty the trough further. Two concessions. First, 48% fT\>MIC
still clears the conventional 40% carbapenem target at the breakpoint
MIC, so this figure alone does not explain a mortality odds ratio of
4.6; the mechanism becomes sufficient only with higher unbound
fractions, augmented clearance or a 100% target. Present it as the
plausible mechanism, not the demonstrated one. Second, the same identity
cuts against the caspofungin backup slide: caspofungin is highly bound,
low-extraction and AUC-driven, so a lower TOTAL AUC with low albumin
does not by itself mean a lower unbound AUC. The identity - unbound AUC
independent of binding - is not a parameter choice, it is algebra, and
it is the only part of the figure you need to defend.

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

## Slide 22 · Hypoalbuminaemia linked to failure of ertapenem and ceftriaxone

*about 1.5 min, clock 24:33*

Yes, consistently in one direction, and almost all of it confounded.

Top panel, adjusted estimates. Hypoalbuminaemia goes with worse outcomes
on ertapenem, odds ratio 4.6, and on ceftriaxone, about 4. The key row
is the blue square: in the same Zusman cohort, with the low-binding
carbapenems imipenem and meropenem, there was no association. That
within-cohort control is the best evidence that binding, not just
severity, is involved.

Bottom panel: smaller unadjusted cohorts, same direction, mostly not
significant on their own.

The caveat: albumin is one of the strongest prognostic markers in
medicine, so every study here compares sick with sicker. And not one of
them measured unbound drug. That is the study still to be done.

Transition: let me pull the three claims together on one timeline.

#### Background and if asked

Answer to the question “is there outcome evidence?”: yes, consistently
in one direction, and almost all of it confounded. Albumin is one of the
strongest prognostic markers in hospital medicine, so every cohort
compares sick with sicker. Zusman 2015 is the exception that proves the
point: prospective, 279 patients, the association between
hypoalbuminaemia and 30-day death was OR 4.6 (2.1-10.1) with ertapenem
and 1.2 (0.5-2.7) with imipenem or meropenem in the same cohort (P =
0.02 for the interaction). That design has not been repeated. Against
it: Shah 2026 finds the same slower sterilisation with cefazolin, which
is less bound and given q8h; Moser 2021 (measured unbound
flucloxacillin) found the deaths among patients with HIGH free
concentrations (14.8 vs 1.7 mg/L). Both findings fit the mechanism on
the previous slide: the average unbound exposure is preserved, the
trough is not, so the signal concentrates in the once-daily highly bound
drugs and fades with shorter intervals and with lower-bound agents. Note
that every study here is a total-concentration study - no outcome study
measured unbound drug, which is the study still to be done. Full table:
hypoalbuminaemia_outcomes_evidence_table.md in the repo.

## Slide 23 · In the first 48 hours dose for the infection; after that, dose for the organ function you measure

*about 1.25 min, clock 25:48*

The whole talk on one timeline.

From 0 to 48 hours, dose for the infection: a full loading dose, set by
volume and not by the kidney; an unreduced maintenance dose of a
wide-index β-lactam; prolonged infusion. And watch the urine: when it
comes back, reassess that day.

At 48 hours, reassess with more than a creatinine: urinary clearance or
cystatin C, urine output, the RRT dose. Then adjust, up for augmented
clearance or down for persistent kidney injury, cefepime first.

In red, the exceptions. Narrow-index drugs are individualised and
measured from the first dose. And for the highly bound once-daily drugs
when albumin is low: 2 grams of ceftriaxone, meropenem rather than
ertapenem.

At the bottom, our patient: 2 grams of meropenem as a load, then 1 gram
every 8 hours by prolonged infusion, not every 12. Her urine returned
overnight, so she is reassessed on day 2; with a measured clearance of
160 she goes up to 2 grams every 8 hours. Had she stayed anuric, she
would have been reduced from day 3.

#### Background and if asked

The patient strip uses the simulation: at a clearance of 160 mL/min, 2 g
q8h over 3 h is the regimen that keeps the whole of the last interval
above the MIC of 2 mg/L. That is above the labelled meropenem dose for
most indications; say so if asked.

## Slide 24 · Three fundamental aspects of antibiotic dosing in patients with renal or hepatic dysfunction are changing

*No notes.*

## Backup, not numbered · Backup slides

*section divider*

Not presented. Everything below was cut from the 43-minute version to
reach 25 minutes; use for questions.

## Backup, not numbered · Backup: few antimicrobials carry a hepatic dose adjustment; for β-lactams, kidney function and albumin matter more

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

## Backup, not numbered · Backup: do not reduce caspofungin for a Child-Pugh B score driven by hypoalbuminaemia, not by cirrhosis

Backup, if asked about echinocandins or Child-Pugh. In septic ICU
patients without cirrhosis the Child-Pugh score reads B for reasons
unrelated to liver function, and Kurland and Martial both recommend not
reducing caspofungin on that basis. Genuine cirrhosis, as in our
patient, is still a reason to follow the label.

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
up to MIC 0.125. Caveats to concede: 46 and 21 patients, a preclinical
PK/PD target, and genuine cirrhosis is still a reason to follow the
label. Weakness to concede: both studies used total caspofungin
concentrations. Caspofungin is about 97% bound, low-extraction and
AUC-driven, so by the identity on the binding-mechanism slide a lower
total AUC with low albumin need not mean a lower unbound AUC. Albumin
explained about 20% of the variance in AUC (r = 0.45).

## Backup, not numbered · Backup: an albumin correction of the phenytoin type fails for β-lactams, and performs poorly even for phenytoin in the ICU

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

## Backup, not numbered · Backup: extended and continuous infusion are equivalent at 50% fT\>MIC; they separate only under stricter targets

Backup slide, only if asked whether continuous infusion beats extended
infusion.

Short answer: at a 50% fT\>MIC target, every prolonged regimen gets
there; they only separate at the strict 100% target, and that is a
trough effect. Giving the same daily dose every 6 instead of every 8
hours recovers most of the gap. The trials compared prolonged with bolus
infusion, and that is the only claim the evidence supports.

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
