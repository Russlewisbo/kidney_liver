# =============================================================================
# Section 3. The 2026 exchange on ertapenem and hypoalbuminaemia, and the data
# it turns on: MEASURED ertapenem half-life from total and unbound
# concentrations. Published values only - nothing is simulated.
#
# Source of every half-life plotted: Table 1 of Gandia P, Hraiech S, Eldin C,
# Toutain PL, Guilhaumou R. Avoiding ertapenem in critically ill patients with
# hypoalbuminemia: is the pharmacokinetic rationale correct? Clin Infect Dis
# 2026, doi 10.1093/cid/ciag757 (accepted manuscript read 27 Nov 2026). The
# table collects the studies cited by the IDSA 2026 guidance for its statement
# that hypoalbuminaemia leads to "enhanced clearance and a shortened serum
# half-life", and the comparator studies reproduced in them:
#   Critically ill
#     Burkhardt 2007 (17 patients, early-onset VAP)   total 4.15 +/- 1.33 h (as reported)
#     Liebchen 2014 (6 ICU patients)                  total 4.71 [3.76-6.52], unbound 4.36 [3.25-8.15] h (median [min-max])
#     Brink 2009 (8 patients, severe sepsis)          geometric mean: total 4.5, unbound 4.8 h
#                                                     (arithmetic mean +/- SD 5.7 +/- 4.9 and 10.1 +/- 18.2 h: SD exceeds
#                                                      the mean, so the geometric means are plotted)
#   Healthy volunteers / comparator subjects
#     Pletz 2004 (10 healthy young volunteers)        total 4.5 h (single dose), 4.3 h (multiple dose), geometric mean
#     Majumdar (16 subjects)                          total 3.8 h
#     Musson (8 subjects)                             unbound 4.7 h
# Independent check (27 Nov 2026): Pletz 4.5/4.3 h confirmed in the paper's Table 1; Liebchen and
# Burkhardt values matched text fragments of the papers; Brink's half-lives could not be read in the
# original (closed access) and rest on Gandia's table.
# The red line is NOT data: it is the 2.7 h half-life that the binding-only model
# (27_binding_trough_mechanism.R) predicts for low albumin, drawn for contrast.
# Reply: Heil EL, Justo JA. Bound and bothered: the nuanced implications of severe
# hypoalbuminemia on ertapenem exposure. Clin Infect Dis 2026, doi 10.1093/cid/ciag758.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2); library(patchwork)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"
base_theme <- function(bs = 17) theme_minimal(base_size = bs) +
  theme(panel.grid.minor = element_blank(),
        plot.title = element_text(face = "bold", color = col_navy, size = bs * 0.95),
        plot.subtitle = element_text(color = col_dark, size = bs * 0.75),
        plot.margin = margin(6, 10, 4, 8))

hl <- tribble(~study, ~grp, ~conc, ~est, ~lo, ~hi,
  "Burkhardt 2007\n17 patients, ventilator pneumonia", "Critically ill", "Total",   4.15, 4.15 - 1.33, 4.15 + 1.33,
  "Liebchen 2014\n6 ICU patients",                     "Critically ill", "Total",   4.71, 3.76, 6.52,
  "Liebchen 2014\n6 ICU patients",                     "Critically ill", "Unbound", 4.36, 3.25, 8.15,
  "Brink 2009\n8 patients, severe sepsis",             "Critically ill", "Total",   4.5,  NA,   NA,
  "Brink 2009\n8 patients, severe sepsis",             "Critically ill", "Unbound", 4.8,  NA,   NA,
  "Pletz 2004, single dose\n10 healthy volunteers",    "Volunteers,\ncomparators", "Total",   4.5, NA, NA,
  "Pletz 2004, multiple dose\n10 healthy volunteers",  "Volunteers,\ncomparators", "Total",   4.3, NA, NA,
  "Majumdar\n16 subjects",                             "Volunteers,\ncomparators", "Total",   3.8, NA, NA,
  "Musson\n8 subjects",                                "Volunteers,\ncomparators", "Unbound", 4.7, NA, NA) |>
  mutate(study = factor(study, rev(unique(study))),
         grp = factor(grp, c("Critically ill", "Volunteers,\ncomparators")),
         conc = factor(conc, c("Total", "Unbound")))
MODEL_LOW <- 2.7
pd <- position_dodge(width = 0.55)
pA <- ggplot(hl, aes(est, study, color = conc, shape = conc, group = conc)) +
  geom_vline(xintercept = MODEL_LOW, color = col_red, linetype = "22", linewidth = 0.9) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = 0.22, orientation = "y", linewidth = 0.9, position = pd, na.rm = TRUE) +
  geom_point(size = 4.8, fill = "white", stroke = 1.5, position = pd) +
  facet_grid(grp ~ ., scales = "free_y", space = "free_y") +
  scale_color_manual(values = c(Total = col_navy, Unbound = col_blue), name = "Half-life from") +
  scale_shape_manual(values = c(Total = 16, Unbound = 21), name = "Half-life from") +
  scale_x_continuous(limits = c(0, 9), breaks = seq(0, 8, 2), expand = c(0, 0)) +
  labs(x = "Ertapenem elimination half-life (h)", y = NULL,
       title = "Measured half-life: about 4 to 5 h in every group",
       subtitle = "As tabulated by Gandia 2026 from the studies cited in the guidance.\nBars: range (Liebchen), SD (Burkhardt). Red dashed line: 2.7 h, the\nlow-albumin prediction of the binding-only model (not data)") +
  base_theme(17) +
  theme(panel.grid.major.y = element_blank(), legend.position = "bottom", legend.text = element_text(size = 13),
        legend.title = element_text(size = 13), plot.title.position = "plot",
        strip.text.y = element_text(angle = 270, size = 11.5, face = "bold", color = col_navy, lineheight = 0.9),
        axis.text.y = element_text(size = 12, color = col_navy, lineheight = 0.9))

pos <- tribble(~y, ~head, ~body, ~colr,
  3, "IDSA 2026 guidance",
     "For ESBL-E infection, meropenem or imipenem are preferred\nover ertapenem in critically ill or hypoalbuminaemic patients.\nRationale given: a higher unbound fraction, enhanced\nclearance and a shortened half-life", col_navy,
  2, "Gandia and colleagues",
     "Total clearance rises with the unbound fraction; elimination\nof unbound drug does not. The cited studies show no shorter\nhalf-life. Optimise ertapenem (12-hourly dosing, unbound\nTDM) rather than exclude it on this argument", col_blue,
  1, "Heil and Justo, for the guidance",
     "The sentence was an oversimplification: half-life depends on\nvolume and clearance, and both change in critical illness.\nThe advice is caution with imperfect data, not proof\nthat low albumin reduces efficacy", col_red)
pB <- ggplot(pos) +
  geom_rect(aes(xmin = 0, xmax = 0.02, ymin = y - 0.42, ymax = y + 0.42, fill = colr)) +
  geom_text(aes(x = 0.05, y = y + 0.3, label = head, color = colr), hjust = 0, vjust = 0.5, fontface = "bold", size = 4.9) +
  geom_text(aes(x = 0.05, y = y - 0.1, label = body), hjust = 0, vjust = 0.5, size = 4.0, color = col_dark, lineheight = 0.98) +
  scale_fill_identity() + scale_color_identity() +
  scale_x_continuous(limits = c(0, 1), expand = c(0, 0)) + scale_y_continuous(limits = c(0.5, 3.6), expand = c(0, 0)) +
  labs(title = "The exchange (Clin Infect Dis, Nov 2026)") +
  theme_void(base_size = 17) +
  theme(plot.title = element_text(face = "bold", color = col_navy, size = 17 * 0.95), plot.margin = margin(6, 6, 4, 14))
p <- pA + pB + plot_layout(widths = c(1, 1))
ggsave("figures/ertapenem_halflife_debate.png", p, width = 14, height = 6.5, dpi = 300, bg = "white")
cat("figure written\n")
