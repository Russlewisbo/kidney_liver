# =============================================================================
# Prolonged vs intermittent beta-lactam infusion: randomised evidence on MORTALITY.
# Values checked against the full texts on 27 Nov 2026.
#   MERCY     Monti 2023, JAMA 330:141. n = 607. 90-day mortality 127/303 vs 127/304,
#             RR 1.00 (95% CI 0.83-1.21). [The RR 0.96 (0.81-1.13) in the abstract is the
#             PRIMARY COMPOSITE of 28-day mortality and emergence of pan/extensively
#             drug-resistant bacteria; 28-day mortality alone was RR 0.92 (0.73-1.17).]
#   BLING III Dulhunty 2024, JAMA 332:629. n = 7,031. 90-day mortality 24.9% vs 26.8%:
#             primary analysis OR 0.91 (95% CI 0.81-1.01), P = .08; prespecified adjusted
#             analysis (sex, APACHE II, source of admission, beta-lactam) OR 0.89
#             (0.79-0.99), P = .04. Clinical cure 55.7% vs 50.0%, OR 1.26 (1.15-1.38).
#   Meta-analysis Abdul-Aziz 2024, JAMA 332:638. 18 RCTs, n = 9,108, 90-day mortality
#             RR 0.86 (95% CREDIBLE interval 0.72-0.98), Bayesian.
#   Focused update Hong 2026, Pharmacotherapy. 28 RCTs, mortality RR 0.91 (95% CI 0.85-0.97).
# The two pooled estimates CONTAIN MERCY and BLING III: the rows are not independent.
# The simulation inset that used to sit beside this plot is now a backup slide
# (11_infusion_benefit_by_clearance.R).
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"
base_theme <- function(bs = 17) theme_minimal(base_size = bs) + theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold", color = col_navy, size = bs * 0.95), plot.subtitle = element_text(color = col_dark, size = bs * 0.75), plot.margin = margin(8, 10, 8, 8))

fo <- tribble(~study, ~type, ~lab, ~est, ~lo, ~hi,
  "MERCY (2023), n = 607\n90-day mortality",                          "Single trial",          "RR 1.00 (95% CI 0.83-1.21)",  1.00, 0.83, 1.21,
  "BLING III (2024), n = 7,031\n90-day mortality, primary analysis", "Single trial",          "OR 0.91 (95% CI 0.81-1.01)",  0.91, 0.81, 1.01,
  "BLING III, prespecified\nadjusted analysis",                      "Single trial, adjusted", "OR 0.89 (95% CI 0.79-0.99)", 0.89, 0.79, 0.99,
  "Meta-analysis, 18 RCTs (2024)\nn = 9,108, 90-day mortality",      "Pooled",                "RR 0.86 (95% CrI 0.72-0.98)", 0.86, 0.72, 0.98,
  "Focused update, 28 RCTs (2026)\nmortality",                       "Pooled",                "RR 0.91 (95% CI 0.85-0.97)",  0.91, 0.85, 0.97) |>
  mutate(study = factor(study, rev(study)))
p <- ggplot(fo, aes(est, study, color = type)) +
  geom_vline(xintercept = 1, linetype = "dashed", color = col_dark) +
  geom_errorbar(aes(xmin = lo, xmax = hi), width = 0.18, orientation = "y", linewidth = 1) +
  geom_point(aes(shape = type), size = 5.5, fill = "white", stroke = 1.4) +
  geom_text(aes(x = 1.30, label = lab), hjust = 0, size = 4.7, color = col_navy, show.legend = FALSE) +
  annotate("text", x = 0.98, y = 0.42, label = "favours prolonged infusion", hjust = 1, size = 4.1, color = col_dark) +
  annotate("text", x = 1.02, y = 0.42, label = "favours intermittent", hjust = 0, size = 4.1, color = col_dark) +
  scale_x_log10(limits = c(0.66, 2.05), breaks = c(0.7, 0.8, 0.9, 1, 1.1, 1.2)) +
  scale_color_manual(values = c("Pooled" = col_blue, "Single trial" = col_navy, "Single trial, adjusted" = col_navy), guide = "none") +
  scale_shape_manual(values = c("Pooled" = 18, "Single trial" = 15, "Single trial, adjusted" = 22), guide = "none") +
  scale_y_discrete(expand = expansion(add = c(0.85, 0.5))) +
  coord_cartesian(clip = "off") +
  labs(x = "Mortality, prolonged vs intermittent infusion (log scale)", y = NULL,
       title = "Single trials: confidence intervals include no effect. Pooled estimates favour prolonged infusion",
       caption = "RR = risk ratio, OR = odds ratio, CrI = Bayesian credible interval. The pooled estimates include MERCY and BLING III, so the rows are not independent.\nBLING III also reported higher clinical cure with continuous infusion: 55.7% vs 50.0%.") +
  base_theme(16) + theme(panel.grid.major.y = element_blank(),
                         axis.text.y = element_text(size = 13, color = col_navy, lineheight = 0.9, hjust = 1),
                         plot.title.position = "plot",
                         plot.caption = element_text(size = 12, color = col_dark, hjust = 0, lineheight = 1.05, margin = margin(t = 10)),
                         plot.caption.position = "plot")
ggsave("figures/prolonged_infusion_forest.png", p, width = 13, height = 5.9, dpi = 300, bg = "white")
