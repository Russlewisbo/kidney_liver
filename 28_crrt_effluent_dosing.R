# =============================================================================
# CRRT slides. Effluent flow rate, not creatinine, sets the dose of the newer
# beta-lactams on CRRT. Every dose below is transcribed; nothing is interpolated.
#   Cefiderocol      FETROJA US PI (rev. 2/2026), Table 2; derivation Wenzler 2022
#                    (Clin Pharmacokinet 61:539-552): in vitro CL_CRRT = 0.497 + 0.655 x Qeff
#                    (L/h), mean sieving/saturation coefficient 0.90 across mode, filter,
#                    flow and dilution point. Validated in 14 CVVHDF patients (Fouad 2024,
#                    OFID ofae451): effluent 2.08-5.06 L/h, 100% fT>MIC up to 8 mg/L.
#   Aztreonam-avib.  EMBLAVEO EU SmPC, Table 3 (no residual renal function assumed);
#                    1-2 L/h and 3-5 L/h only - 2-3 L/h is not covered by the SmPC.
#                    The US PI (rev. 6/2026) has no CRRT dosing.
#   Sulbactam-durl.  Ex vivo proposal, Abouelhassan 2025 (AAC 69:e01674-23). Not labelled.
#   Cefepime-tanib.  Ex vivo proposal, Fouad 2025 (AAC 69:e00061-25). Not labelled.
#   Sieving/saturation coefficients: McGrath 2025 (JAC 80:2109-2116) for cefepime,
#   meropenem, levofloxacin, micafungin; the three papers above for the rest.
# Daily dose = maintenance dose of the first-named component x doses per day.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2); library(tidyr); library(patchwork)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"

# ---- Panel A: daily maintenance dose by effluent flow rate -------------------
drugs <- c("Cefiderocol\nUS label", "Aztreonam-avibactam\nEU label (aztreonam)",
           "Sulbactam-durlobactam\nex vivo (sulbactam)", "Cefepime-taniborbactam\nex vivo (cefepime)")
steps <- tribble(
  ~drug,     ~lo, ~hi, ~regimen,             ~daily,
  drugs[1],  0.5, 2.0, "1.5 g q12h",          3.0,
  drugs[1],  2.0, 3.0, "2 g q12h",            4.0,
  drugs[1],  3.0, 4.0, "1.5 g q8h",           4.5,
  drugs[1],  4.0, 5.0, "2 g q8h",             6.0,
  drugs[2],  1.0, 2.0, "0.675 g q8h",         2.025,
  drugs[2],  3.0, 5.0, "0.75 g q6h",          3.0,
  drugs[3],  0.5, 3.0, "1 g q8h",             3.0,
  drugs[3],  3.0, 5.0, "1 g q6h",             4.0,
  drugs[4],  0.5, 3.5, "1 g q8h",             3.0,
  drugs[4],  3.5, 5.0, "2 g q8h",             6.0) |>
  mutate(drug = factor(drug, drugs), mid = (lo + hi) / 2)
# Maintenance daily dose with normal kidney function, same component
ref <- tibble(drug = factor(drugs, drugs), normal = c(6, 6, 4, 6),
              lab = c("2 g q8h", "1.5 g q6h", "1 g q6h", "2 g q8h"))
gap <- tibble(drug = factor(drugs[2], drugs), lo = 2, hi = 3)

pa <- ggplot(steps) +
  geom_rect(data = gap, aes(xmin = lo, xmax = hi, ymin = -Inf, ymax = Inf), fill = "#f3e3e3", inherit.aes = FALSE) +
  geom_text(data = gap, aes(x = 2.5, y = 4.6, label = "2-3 L/h\nnot in\nlabel"), size = 3.6, color = col_red, lineheight = 0.9) +
  geom_hline(data = ref, aes(yintercept = normal), linetype = "dashed", color = col_grey, linewidth = 0.8) +
  geom_segment(aes(x = lo, xend = hi, y = daily, yend = daily), linewidth = 2.6, color = col_navy, lineend = "butt") +
  geom_text(aes(x = mid, y = daily + 0.3, label = regimen), size = 3.7, color = col_navy, fontface = "bold") +
  facet_wrap(~drug, nrow = 1) +
  scale_x_continuous(limits = c(0.5, 5), breaks = 1:5) +
  scale_y_continuous(limits = c(1.2, 6.8), breaks = 2:6) +
  labs(x = "Effluent flow rate (L/h)", y = "Daily maintenance dose (g)",
       title = "Daily dose rises with the effluent flow rate, back towards the dose for normal kidney function",
       subtitle = "Dashed line: daily dose with normal kidney function. Aztreonam-avibactam keeps a loading dose, set by band; cefiderocol has none") +
  theme_minimal(base_size = 15) +
  theme(panel.grid.minor = element_blank(), panel.spacing.x = unit(1.2, "lines"),
        strip.text = element_text(face = "bold", color = col_navy, size = 12.5, lineheight = 0.95),
        plot.title = element_text(face = "bold", color = col_navy, size = 15.5),
        plot.subtitle = element_text(color = col_dark, size = 12),
        plot.margin = margin(8, 10, 4, 8))

# ---- Panel B: the filter removes unbound drug -------------------------------
sc <- tribble(
  ~agent,          ~sc,   ~sd,
  "Sulbactam",     1.14,  0.12,
  "Cefepime",      1.01,  0.11,
  "Meropenem",     1.05,  0.10,
  "Taniborbactam", 1.03,  0.07,
  "Durlobactam",   0.93,  0.08,
  "Cefiderocol",   0.90,  NA,
  "Levofloxacin",  0.87,  0.09,
  "Micafungin",    0.01,  NA) |>
  mutate(agent = factor(agent, rev(agent)))
pb <- ggplot(sc, aes(sc, agent)) +
  geom_vline(xintercept = 1, linetype = "dashed", color = col_grey) +
  geom_errorbar(aes(xmin = sc - sd, xmax = sc + sd), width = 0.25, orientation = "y", color = col_navy, na.rm = TRUE) +
  geom_point(size = 3.8, color = col_navy) +
  annotate("text", x = 0.06, y = 1, label = "< 0.01 (>99% bound)", hjust = 0, size = 3.7, color = col_red) +
  scale_x_continuous(limits = c(0, 1.3), breaks = seq(0, 1.25, 0.25)) +
  labs(x = "Sieving coefficient (ex vivo)", y = NULL,
       title = "The filter clears\nunbound drug",
       subtitle = expression(CL[CRRT] %~~% S[C] %*% Q[effluent])) +
  theme_minimal(base_size = 15) +
  theme(panel.grid.minor = element_blank(), panel.grid.major.y = element_blank(),
        axis.text.y = element_text(color = col_dark, size = 12.5),
        plot.title = element_text(face = "bold", color = col_navy, size = 15.5),
        plot.subtitle = element_text(color = col_dark, size = 13),
        plot.margin = margin(8, 10, 4, 8))

p <- pa + pb + plot_layout(widths = c(3.4, 1)) +
  plot_annotation(caption = "Effluent = all fluid leaving the circuit per hour (replacement + dialysate + net removal). Cefiderocol: in vitro CRRT clearance = 0.497 + 0.655 x effluent (L/h).\nLabel regimens are initial doses that assume no residual kidney function; recalculate when the delivered flow rate changes, CRRT stops, or urine returns.",
                  theme = theme_minimal(base_size = 17) + theme(plot.caption = element_text(hjust = 0, size = 11.5, color = col_red, lineheight = 1.0)))
ggsave("figures/crrt_effluent_dosing.png", p, width = 16, height = 6.6, dpi = 300, bg = "white")
