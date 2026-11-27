# =============================================================================
# Section 2 closing slide. Future of GFR monitoring for dosing: biomarkers and
# point-of-care measured GFR. Table graphic; every number is from the source named.
#   Creatinine     Baptista 2014: R = 0.2 vs 8-h measured CrCl in ICU patients.
#   Cystatin C     Barreto 2025 (Crit Care Med 53:e941): eGFRcr-cys cefepime nomogram,
#                  100% fT>MIC at 24 h 76% vs 38% with administered doses (simulation,
#                  n = 120). Kagedal 2025 (Crit Care Explor 7:e1269): eGFRcys
#                  underestimated, eGFRcr overestimated iohexol GFR in ICU patients.
#   Proenkephalin  Beunders 2023 (Kidney Int Rep 8:2345): n = 1,354 stable and critically
#                  ill, mGFR by iohexol/iothalamate; PENK equation P30 83% vs 80% CKD-EPI
#                  2021 (P = 0.13). Martin 2025 (IJMS 26:2602): 4,169 ICU patients, no mGFR.
#   Iohexol        Kagedal 2025: GFR from the CT contrast dose, n = 26 ICU patients,
#                  R2 0.88 vs standard low-dose iohexol.
#   Transdermal    Dorshow 2026 (Kidney Int Rep 11:103797): pivotal, n = 182, P30 94%
#                  (89-97%). FDA SSED P230019: results in 8-24 h; not approved for GFR
#                  < 15 or > 120 mL/min/1.73 m2, dialysis or anuria. Approved Jan 2025.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2); library(tidyr)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"

tab <- tribble(~method, ~status, ~time, ~evidence, ~gap,
  "Creatinine eGFR\n(filtration-marker estimate)", "Today's default",                       "Routine",
    "ICU: R = 0.2 against measured\ncreatinine clearance",                          "Production falls in sepsis,\ncirrhosis and low muscle mass",
  "Cystatin C eGFR\n(filtration-marker estimate)", "Available now",                     "Same day where\nrun in-house",
    "Cefepime nomogram: target attained\n76% vs 38% (simulation, n = 120)",         "Raised by inflammation and steroids;\ncohort excluded AKI stage 2+ and RRT",
  "Proenkephalin (penKid)\n(filtration-marker estimate)", "Emerging biomarker",                   "Point of care",
    "P30 83% vs 80% for CKD-EPI 2021\n(n = 1,354, stable and ICU)",                 "No dosing data; ICU cohorts\nwithout a measured GFR",
  "Iohexol plasma clearance\n(measured GFR)", "Reference method; can use\nthe CT contrast dose", "Hours; timed samples\nand HPLC",
    "ICU, after CT: R\u00b2 0.88 against\nstandard low-dose iohexol (n = 26)",          "Laboratory-bound; best used\ninside Bayesian MIPD",
  "Transdermal fluorescence\n(measured GFR; chest sensor)", "FDA-approved 2025",   "8-24 h",
    "P30 94% against plasma\nmeasured GFR (n = 182)",                              "Not approved for GFR < 15 or > 120,\ndialysis or anuria; no ICU data") |>
  mutate(row = rev(seq_len(n())), kind = ifelse(grepl("^Creatinine eGFR", method), "ref", "new"))

long <- tab |> pivot_longer(c(method, status, time, evidence, gap), names_to = "col", values_to = "txt") |>
  mutate(x = c(method = 0, status = 3.0, time = 5.35, evidence = 7.25, gap = 10.95)[col],
         face = ifelse(col %in% c("method", "gap"), "bold", "plain"),
         colr = case_when(col == "method" ~ col_navy, col == "gap" ~ col_red,
                          col == "evidence" & kind == "new" ~ col_blue, TRUE ~ col_dark))
hdrs <- tibble(x = c(0, 3.0, 5.35, 7.25, 10.95),
               txt = c("Method", "Status", "Time to result", "Best evidence", "Gap for ICU dosing"))
xmax <- 14.6
p <- ggplot() +
  geom_rect(data = tab, aes(xmin = -0.1, xmax = xmax, ymin = row - 0.45, ymax = row + 0.45, fill = kind), alpha = 0.5) +
  scale_fill_manual(values = c(new = "#eef4fb", ref = "#f3f3f3"), guide = "none") +
  geom_text(data = long, aes(x, row, label = txt, fontface = face), color = long$colr, hjust = 0, size = 3.9, lineheight = 0.85) +
  geom_text(data = hdrs, aes(x, max(tab$row) + 1.0, label = txt), hjust = 0, size = 4.5, fontface = "bold", color = col_navy) +
  annotate("segment", x = -0.1, xend = xmax, y = max(tab$row) + 0.6, yend = max(tab$row) + 0.6, color = col_navy, linewidth = 0.6) +
  scale_x_continuous(limits = c(-0.1, xmax), expand = c(0, 0)) +
  scale_y_continuous(limits = c(0.4, max(tab$row) + 1.4), expand = c(0, 0)) +
  theme_void() + theme(plot.margin = margin(6, 8, 6, 8))
ggsave("figures/gfr_future_methods.png", p, width = 14.5, height = 5.4, dpi = 300, bg = "white")
