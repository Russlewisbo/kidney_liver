# =============================================================================
# PK/PD target attainment by trial arm in three randomised trials of
# individualised antibiotic dosing in ICU patients (all published 2022).
# Published values, checked against the full texts on 27 Nov 2026. THE THREE
# TRIALS TESTED DIFFERENT INTERVENTIONS and must not be lumped as "TDM":
#   TARGET   Hagel 2022, Intensive Care Med. Daily TDM-guided dose adjustment of
#            continuous-infusion piperacillin/tazobactam, n = 249.
#            Target attainment 37.3% vs 14.6%; mean SOFA 7.9 vs 8.2, P = 0.39.
#   DOLPHIN  Ewoldt 2022, Intensive Care Med. Model-informed precision dosing
#            (Bayesian software fed by measured concentrations; UNBOUND drug for
#            ceftriaxone and flucloxacillin) of beta-lactams and ciprofloxacin,
#            n = 388. First sample within 36 h of the first dose, advice within
#            12 h of sampling. Attainment at day 3 (re-evaluation): 59.5% (69/116)
#            MIPD vs 60.4% (64/106) standard. ICU stay: adjusted IRR 1.16
#            (0.96-1.41).
#   Right Dose, Right Now  Roggeveen 2022, Crit Care. AutoKinetics dosing SOFTWARE
#            (population model + electronic-record data). Plasma concentrations of
#            ciprofloxacin, meropenem and ceftriaxone were stored and assayed
#            later: NO concentration feedback reached the bedside for these drugs
#            (routine TDM feedback existed for vancomycin only). 252 consented.
#            Attainment in the first 24 h, software vs standard: ciprofloxacin
#            29/42 (69%) vs 1/29 (3%); meropenem 12/19 (63%) vs 12/15 (80%);
#            ceftriaxone 37/39 (95%) vs 31/32 (97%). Clinical endpoints unchanged.
# Target definitions and sampling days differ between trials: compare arms
# WITHIN a trial, never bars BETWEEN trials.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2)})
col_int <- "#1f77b4"; col_std <- "#9aa3ad"; col_navy <- "#1f3a5f"

tr <- c("TARGET\nTDM-guided dosing",
        "DOLPHIN\nmodel + TDM (MIPD)",
        "Right Dose, Right Now\ndosing software, no beta-lactam TDM feedback")
d <- tribble(
  ~trial, ~drug,                                   ~arm,       ~pct,
  tr[1],  "Piperacillin/\ntazobactam",              "Standard", 14.6,
  tr[1],  "Piperacillin/\ntazobactam",              "Guided",   37.3,
  tr[2],  "Beta-lactams +\nciprofloxacin, day 3",   "Standard", 60.4,
  tr[2],  "Beta-lactams +\nciprofloxacin, day 3",   "Guided",   59.5,
  tr[3],  "Ciprofloxacin",                          "Standard",  3,
  tr[3],  "Ciprofloxacin",                          "Guided",   69,
  tr[3],  "Meropenem",                              "Standard", 80,
  tr[3],  "Meropenem",                              "Guided",   63,
  tr[3],  "Ceftriaxone",                            "Standard", 97,
  tr[3],  "Ceftriaxone",                            "Guided",   95) |>
  mutate(trial = factor(trial, tr), drug = factor(drug, unique(drug)),
         arm = factor(arm, c("Standard", "Guided")))
outc <- tibble(trial = factor(tr, tr), x = c(1, 1, 2),
               lab = c("Mean SOFA 7.9 vs 8.2\nP = 0.39",
                       "ICU stay: adjusted IRR\n1.16 (0.96-1.41)",
                       "Clinical endpoints:\nno difference"))
p <- ggplot(d, aes(drug, pct, fill = arm)) +
  geom_col(position = position_dodge(0.78), width = 0.7) +
  geom_text(aes(label = sprintf("%s%%", format(pct, nsmall = 0, drop0trailing = TRUE))),
            position = position_dodge(0.78), vjust = -0.45, size = 4.7, fontface = "bold", color = "#2c3e50") +
  geom_label(data = outc, aes(x = x, y = 119, label = lab), inherit.aes = FALSE, lineheight = 0.95,
             size = 3.9, fill = "#f7f9fc", color = col_navy, linewidth = 0.3, label.padding = unit(0.4, "lines")) +
  facet_grid(~trial, scales = "free_x", space = "free_x") +
  scale_fill_manual(values = c(Standard = col_std, Guided = col_int), name = NULL,
                    labels = c("Standard dosing", "Individualised dosing (intervention arm)")) +
  scale_y_continuous(limits = c(0, 131), breaks = seq(0, 100, 25), expand = c(0, 0), labels = \(x) paste0(x, "%")) +
  labs(x = NULL, y = "Patients attaining the\ntrial's own PK/PD target",
       caption = "Targets and sampling times differ between trials: compare the two arms within a trial, not bars between trials.") +
  theme_minimal(base_size = 17) +
  theme(panel.grid.minor = element_blank(), panel.grid.major.x = element_blank(),
        strip.text = element_text(face = "bold", size = 13, color = col_navy, lineheight = 0.95),
        axis.text.x = element_text(size = 12.5, lineheight = 0.9, color = "#4a4a4a"),
        axis.title.y = element_text(face = "bold", hjust = 0.3, size = 15),
        legend.position = "bottom", legend.text = element_text(size = 13),
        plot.caption = element_text(size = 12, color = "#4a4a4a", hjust = 0, margin = margin(t = 6)),
        panel.spacing = unit(1.4, "lines"), plot.margin = margin(8, 10, 6, 8))
ggsave("figures/tdm_rct_target_attainment.png", p, width = 13.5, height = 6.2, dpi = 300, bg = "white")
