# =============================================================================
# Section 3. Is hypoalbuminaemia linked to worse outcomes on highly bound
# beta-lactams, and is the link specific to the highly bound drug? Three
# principal studies, each with its design and endpoint. All observational;
# values from the published papers, checked 27 Nov 2026; nothing is simulated.
# (Revised: the earlier nine-study panel mixed ORs with inverted HRs, different
#  endpoints, overlapping subgroups and conference abstracts. The full list is
#  kept in hypoalbuminaemia_outcomes_evidence_table.md.)
#
# A. Zusman 2015 (Clin Microbiol Infect 21:54). Prospective cohort, one centre,
#    n = 279, infections due to carbapenem-susceptible Enterobacteriaceae.
#    30-day mortality, albumin < 2.5 g/dL vs higher: OR 4.6 (95% CI 2.1-10.1) in 173
#    ertapenem patients; OR 1.2 (0.5-2.7) in 106 imipenem/meropenem patients;
#    P = 0.02 for the difference between groups (abstract).
# B. Jung 2026 (Clin Infect Dis 83:e931). Retrospective cohort, 3 hospitals,
#    n = 573, ESBL E. coli / K. pneumoniae bacteraemia; inverse probability of
#    treatment weighting. Albumin as a CONTINUOUS variable. 30-day mortality,
#    adjusted HR per 1 g/dL HIGHER albumin: 0.42 (0.15-1.20) in 383 ertapenem
#    patients; 0.39 (0.14-1.09) in 190 meropenem/imipenem/doripenem patients.
#    Interaction (albumin x carbapenem): adjusted HR 0.93 (0.20-4.23), P = .92.
#    PLOTTED INVERTED (per 1 g/dL LOWER albumin = 1/HR, limits swapped) so that
#    both panels read "worse with lower albumin" to the right:
#    2.38 (0.83-6.67) and 2.56 (0.92-7.14). One third of patients were in ICU;
#    the authors call the result supportive rather than definitive.
# C. Ackerman 2020 (Antimicrob Agents Chemother 64:e00066-20). Retrospective,
#    propensity-matched, 7 ICUs, ceftriaxone 1 g vs 2 g daily, n = 212.
#    Treatment failure (death or escalation): 17.0% vs 5.7%, P = 0.0156.
#    Subgroup albumin <= 2.5 g/dL (n = 54; 23 on 1 g, 31 on 2 g): 30.4% vs 9.7%,
#    P = 0.0779 - unadjusted and not significant.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2); library(patchwork)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"
base_theme <- function(bs = 17) theme_minimal(base_size = bs) + theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold", color = col_navy, size = bs * 0.95), plot.subtitle = element_text(color = col_dark, size = bs * 0.75), plot.margin = margin(8, 10, 8, 8))

forest <- function(d, title, subtitle, xlab, note, xr = 22) {
  ggplot(d, aes(est, drug, color = drug)) +
    geom_vline(xintercept = 1, linetype = "dashed", color = col_dark) +
    geom_errorbar(aes(xmin = lo, xmax = hi), width = 0.2, linewidth = 1, orientation = "y") +
    geom_point(aes(shape = drug), size = 5.2) +
    geom_text(aes(x = xr, label = lab), hjust = 0, size = 4.3, color = col_navy) +
    annotate("text", x = xr, y = 0.42, label = note, hjust = 0, size = 4.2, color = col_dark, fontface = "bold") +
    scale_x_log10(limits = c(0.4, 150), breaks = c(0.5, 1, 2, 4, 8, 16)) +
    scale_color_manual(values = c(col_blue, col_red), guide = "none") +
    scale_shape_manual(values = c(15, 16), guide = "none") +
    scale_y_discrete(expand = expansion(add = c(0.95, 0.55))) +
    labs(x = xlab, y = NULL, title = title, subtitle = subtitle) +
    base_theme(15) + theme(panel.grid.major.y = element_blank(), plot.title.position = "plot",
                           axis.text.y = element_text(size = 12.5, color = col_navy, lineheight = 0.9),
                           axis.title.x = element_text(size = 12.5))
}
lv <- c("Meropenem or imipenem", "Ertapenem")
zus <- tibble(drug = factor(c("Ertapenem", "Meropenem or imipenem"), lv),
              est = c(4.6, 1.2), lo = c(2.1, 0.5), hi = c(10.1, 2.7),
              lab = c("OR 4.6 (2.1-10.1), n = 173", "OR 1.2 (0.5-2.7), n = 106"))
jun <- tibble(drug = factor(c("Ertapenem", "Meropenem or imipenem"), lv),
              est = 1/c(0.42, 0.39), lo = 1/c(1.20, 1.09), hi = 1/c(0.15, 0.14),
              lab = c("HR 2.4 (0.8-6.7), n = 383", "HR 2.6 (0.9-7.1), n = 190"))
pz <- forest(zus, "Zusman 2015: the association was specific to ertapenem",
             "Prospective cohort, one centre, n = 279, Enterobacteriaceae infections. 30-day mortality",
             "Odds ratio for death, albumin < 2.5 g/dL vs higher (log scale)", "between drugs: P = 0.02")
pj <- forest(jun, "Jung 2026: the same with either carbapenem",
             "Retrospective cohort, 3 hospitals, n = 573, ESBL bacteraemia, weighted. 30-day mortality",
             "Hazard ratio for death per 1 g/dL lower albumin (log scale; inverse of the published HR)", "interaction: P = 0.92")

ack <- tribble(~grp, ~dose, ~pct,
  "All patients\nn = 212, P = 0.016",        "1 g daily", 17.0,
  "All patients\nn = 212, P = 0.016",        "2 g daily",  5.7,
  "Albumin 2.5 g/dL or less\nn = 54, P = 0.078", "1 g daily", 30.4,
  "Albumin 2.5 g/dL or less\nn = 54, P = 0.078", "2 g daily",  9.7) |>
  mutate(grp = factor(grp, unique(grp)))
pa <- ggplot(ack, aes(grp, pct, fill = dose)) +
  geom_col(position = position_dodge(0.72), width = 0.64) +
  geom_text(aes(label = sprintf("%.1f%%", pct)), position = position_dodge(0.72), vjust = -0.4, size = 4.6, fontface = "bold", color = col_navy) +
  scale_fill_manual(values = c("1 g daily" = col_grey, "2 g daily" = col_blue), name = "Ceftriaxone") +
  scale_y_continuous(limits = c(0, 38), breaks = seq(0, 30, 10), expand = c(0, 0), labels = \(x) paste0(x, "%")) +
  labs(x = NULL, y = "Treatment failure", title = "Ackerman 2020: ceftriaxone dose",
       subtitle = "Retrospective, propensity-matched, 7 ICUs.\nFailure = death or escalation. Subgroup unadjusted") +
  base_theme(15) + theme(legend.position = "bottom", panel.grid.major.x = element_blank(), plot.title.position = "plot",
                         axis.text.x = element_text(size = 12, lineheight = 0.9, color = col_navy),
                         legend.text = element_text(size = 12.5), legend.title = element_text(size = 12.5))
p <- ((pz / pj) | pa) + plot_layout(widths = c(1.75, 1))
ggsave("figures/hypoalbuminaemia_outcomes.png", p, width = 14, height = 6.9, dpi = 300, bg = "white")
cat("figure written\n")
