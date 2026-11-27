# =============================================================================
# Slide 4. Augmented renal clearance: prevalence and consequence.
#   Hefny 2022 (systematic review, 70 studies): pooled ARC prevalence 39 %.
#   Udy 2012 (n = 52 paired troughs/CrCl): trough >= MIC in 58 % (30/52) and
#     >= 4x MIC in 31 % (16/52) overall, i.e. 42 % and 69 % below target.
#   The abstract's "CrCl >= 130 ... associated with trough < MIC in 82 % and
#     < 4x MIC in 72 %" cannot both be P(below target | ARC): 82 % below MIC
#     implies at least 82 % below 4x MIC. Those two figures are therefore NOT
#     plotted until the denominators are checked against the full text; the
#     panel shows the unambiguous whole-cohort values and names ARC as predictor.
# Published summary statistics only.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2); library(patchwork)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"
base_theme <- function(bs = 17) theme_minimal(base_size = bs) + theme(panel.grid.minor = element_blank(), plot.title = element_text(face = "bold", color = col_navy, size = bs * 0.95), plot.subtitle = element_text(color = col_dark, size = bs * 0.75), plot.margin = margin(8, 10, 8, 8))

icons <- tibble(id = 1:100, x = (id - 1) %% 10, y = 9 - (id - 1) %/% 10,
                arc = ifelse(id <= 39, "Augmented renal clearance", "Not augmented"))
p1 <- ggplot(icons, aes(x, y, fill = arc)) +
  geom_tile(width = 0.82, height = 0.82) +
  scale_fill_manual(values = c("Augmented renal clearance" = col_blue, "Not augmented" = "#dfe3e8"), name = NULL) +
  coord_equal() + theme_void(base_size = 17) +
  labs(title = "About 39 of 100 ICU patients have ARC", subtitle = "Pooled across 70 heterogeneous studies (Hefny 2022):\nsepsis 33%, mixed 36%, trauma 58%, neuro ICU 74%\nCrCl >= 130 mL/min/1.73 m\u00b2") +
  theme(legend.position = "bottom", legend.text = element_text(size = 13.5),
        plot.title = element_text(face = "bold", color = col_navy, size = 16, hjust = 0.5),
        plot.subtitle = element_text(color = col_dark, size = 12.5, hjust = 0.5), plot.margin = margin(8, 14, 8, 8))

exp <- tribble(~metric, ~pct, ~frac,
  "Trough < MIC",      42, "22/52",
  "Trough < 4 x MIC",  69, "36/52") |>
  mutate(metric = factor(metric, c("Trough < MIC", "Trough < 4 x MIC")))
p2 <- ggplot(exp, aes(metric, pct, fill = metric)) +
  geom_col(width = 0.55) +
  geom_text(aes(label = paste0(pct, "%\n", frac)), vjust = -0.25, size = 5.2, fontface = "bold", color = col_navy, lineheight = 0.9) +
  scale_fill_manual(values = c("Trough < MIC" = col_blue, "Trough < 4 x MIC" = col_navy), guide = "none") +
  scale_y_continuous(limits = c(0, 100), expand = c(0, 0), labels = \(x) paste0(x, "%")) +
  labs(x = NULL, y = "Beta-lactam troughs below target", title = "One ICU cohort: troughs often below target",
       subtitle = "Udy 2012: 52 troughs with a paired 8-h CrCl.\nCrCl >= 130 predicted a sub-target trough (P < 0.001);\nARC: 2.5-fold odds of missing 100% fT>MIC (Wong 2018)") +
  base_theme(17) + theme(panel.grid.major.x = element_blank(),
                         axis.text.x = element_text(size = 14.5, color = col_navy, face = "bold"))
p <- p1 + p2 + plot_layout(widths = c(1, 1.25))
ggsave("figures/arc_prevalence_exposure.png", p, width = 12.5, height = 5.6, dpi = 300, bg = "white")
