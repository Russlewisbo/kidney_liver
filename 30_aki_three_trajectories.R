# =============================================================================
# Final build of the hypothetical-patient slide: the SAME patient and the SAME
# models as 26_aki_recovery_animation.R, run for three kidneys and two doses,
# and summarised as TABLES (the concentration curves were too busy).
# THE POINT: at the first dose the kidney's course is unknown. If it recovers,
# the table dose spends hours below the selected MIC; if it does not, the full
# dose gives higher exposure (troughs about 17-20 mg/L). 45 mg/L is a PROPOSED
# trough threshold from retrospective data (Imani 2017, used in Roberts 2025):
# one simulated trough below it does not establish safety.
#
# MECHANISTIC SIMULATION OF ONE PATIENT - not data, no variability.
# Kidney: measured CrCl = 20 + (plateau - 20) / (1 + exp(-(t - 22) / 2.5)).
#   No recovery: plateau 20 (stays anuric/oliguric).
#   Recovery to baseline: plateau 100 (returns her baseline creatinine 0.8).
#   Augmented clearance: plateau 160 (the trajectory in builds 1-6).
# Meropenem: V 28.2 L (Bastida 2020), CL = 2.4 + 0.085 x CrCl L/h, MIC 2 mg/L.
# Regimens: TABLE 1 g q12h over 30 min.
#           STD   1 g q8h over 30 min (the unreduced standard dose; no load).
#           EI1   2 g load over 30 min, then 1 g q8h over 3 h.
#           EI2   2 g load over 30 min, then 2 g q8h over 3 h.
# Two tables are written:
#   aki_three_trajectories.png     table dose vs unreduced standard dose (last
#                                  build of the patient slide; extended infusion
#                                  has not been introduced yet at that point)
#   aki_three_trajectories_ei.png  the same, plus the two loading-dose +
#                                  extended-infusion regimens (shown just before
#                                  the prolonged-infusion evidence slide)
# Toxicity reference: trough 45 mg/L, the threshold used in SMARRT (Roberts 2025).
# Keep the model constants in step with 26_aki_recovery_animation.R.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(tidyr); library(ggplot2)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"

V <- 28.2; CL_nr <- 2.4; slope <- (8.35 - CL_nr)/70; MIC <- 2; TOX <- 45
dt <- 0.001; tg <- seq(0, 48, by = dt)
crcl <- function(t, plateau) 20 + (plateau - 20)/(1 + exp(-(t - 22)/2.5))
rate_fun <- function(t, starts, dose, tinf) {
  r <- numeric(length(t)); for (s in starts) r <- r + ifelse(t >= s & t < s + tinf, dose/tinf, 0); r
}
sim <- function(rate, plateau) {
  A <- numeric(length(tg)); CLv <- CL_nr + slope * crcl(tg, plateau)
  for (i in 2:length(tg)) A[i] <- A[i-1] + dt * (rate[i-1] - CLv[i-1]/V * A[i-1])
  A/V
}
regs <- list(
  tab = rate_fun(tg, seq(0, 47.9, by = 12), 1000, 0.5),
  std = rate_fun(tg, seq(0, 47.9, by = 8), 1000, 0.5),
  ei1 = rate_fun(tg, 0, 2000, 0.5) + rate_fun(tg, seq(8, 47.9, by = 8), 1000, 3),
  ei2 = rate_fun(tg, 0, 2000, 0.5) + rate_fun(tg, seq(8, 47.9, by = 8), 2000, 3))
plateaus <- c(20, 100, 160)
rows <- c("Does not recover\nCrCl stays 20 mL/min", "Recovers to her baseline\nCrCl 20 to 100 mL/min", "Augmented clearance\nCrCl 20 to 160 mL/min")

res <- expand.grid(k = 1:3, reg = names(regs), stringsAsFactors = FALSE) |> as_tibble()
res$below <- NA_real_; res$trough <- NA_real_
for (i in seq_len(nrow(res))) {
  C <- sim(regs[[res$reg[i]]], plateaus[res$k[i]])
  res$below[i]  <- sum(C[tg >= 0.5] <= MIC) * dt     # hours below MIC in the first 48 h
  res$trough[i] <- C[length(C)]                       # concentration at 48 h
}
print(as.data.frame(res |> mutate(across(c(below, trough), \(x) round(x, 1)))))

# cell text and colour: red = time below MIC, amber = trough within 20% of the
# 45 mg/L toxicity threshold, blue = covered
cell <- function(below, trough) {
  short <- below >= 0.05; near_tox <- trough >= 0.8 * TOX
  tibble(txt = ifelse(below >= 0.95, sprintf("%.0f h below MIC", below),
               ifelse(short, "Under 1 h below MIC", sprintf("Always above MIC\ntrough %.0f mg/L", trough))),
         fill = ifelse(below >= 0.95, "#f6dede", ifelse(short, "#fbeeee", ifelse(near_tox, "#fbe9cf", "#eef4fb"))),
         colr = ifelse(short, col_red, ifelse(near_tox, "#8a5a00", col_navy)))
}

draw_table <- function(reg_ids, reg_heads, head_fills, costs, widths, title, subtitle, caption, file, emph = integer(0)) {
  nreg <- length(reg_ids); has_cost <- !is.null(costs)
  xl <- c(0, cumsum(widths))[seq_along(widths)]; xr <- cumsum(widths); W <- sum(widths)
  cells <- tibble(row = 1:3, col = 1, txt = rows, fill = "#eef1f5", colr = col_navy, face = "bold")
  for (j in seq_len(nreg)) {
    r <- res |> filter(reg == reg_ids[j]) |> arrange(k)
    cells <- bind_rows(cells, bind_cols(tibble(row = 1:3, col = j + 1, face = "bold"), cell(r$below, r$trough)))
  }
  if (has_cost) cells <- bind_rows(cells, tibble(row = 1:3, col = nreg + 2, txt = costs, fill = "white", colr = col_dark, face = "plain"))
  cells <- cells |> mutate(xmin = xl[col], xmax = xr[col], ymin = 3 - row, ymax = 4 - row)
  hdr <- tibble(col = seq_along(widths), xmin = xl, xmax = xr,
                txt = c("Her kidney over 48 h", reg_heads, if (has_cost) "What the simulation shows"),
                fill = c(col_navy, head_fills, if (has_cost) col_navy))
  p <- ggplot() +
    geom_rect(data = hdr, aes(xmin = xmin, xmax = xmax, ymin = 3, ymax = 3.85, fill = fill), color = "white", linewidth = 1.2) +
    geom_text(data = hdr, aes(x = (xmin + xmax)/2, y = 3.425, label = txt), color = "white", fontface = "bold", size = 5.0, lineheight = 0.92) +
    geom_rect(data = cells, aes(xmin = xmin, xmax = xmax, ymin = ymin, ymax = ymax, fill = fill), color = "white", linewidth = 1.2) +
    geom_text(data = cells, aes(x = (xmin + xmax)/2, y = (ymin + ymax)/2, label = txt, color = colr, fontface = face),
              size = 5.3, lineheight = 0.95)
  if (length(emph)) p <- p + annotate("rect", xmin = xl[min(emph)], xmax = xr[max(emph)], ymin = 0, ymax = 3.85,
                                      fill = NA, color = col_blue, linewidth = 1.6)
  p <- p + scale_fill_identity() + scale_color_identity() +
    scale_x_continuous(limits = c(-0.02, W + 0.02), expand = c(0, 0)) + scale_y_continuous(limits = c(-0.02, 3.87), expand = c(0, 0)) +
    labs(title = title, subtitle = subtitle, caption = caption) +
    theme_void(base_size = 17) +
    theme(plot.title = element_text(face = "bold", color = col_red, size = 18, margin = margin(b = 4)),
          plot.subtitle = element_text(color = col_dark, size = 13.5, margin = margin(b = 12)),
          plot.caption = element_text(color = col_dark, size = 12.5, hjust = 0, margin = margin(t = 10)),
          plot.margin = margin(14, 16, 12, 16))
  ggsave(file, p, width = 12.5, height = 6.6, dpi = 300, bg = "white")
}

cap <- "Hours below MIC: out of the first 48 h. Trough: level at 48 h. Simulation of one patient, not data; MIC 2 mg/L (EUCAST breakpoint)."
draw_table(c("tab", "std"),
           c("Renal-dosing table\n1 g q12h", "Unreduced standard dose\n1 g q8h"),
           c(col_red, col_blue),
           c("Standard dose: higher exposure,\nbelow the proposed 45 mg/L\nthreshold in this simulation",
             "Table dose: 8 h below\nthe selected MIC",
             "Table dose: 13 h below the\nselected MIC; standard dose: 7 h"),
           c(3.5, 2.7, 3.1, 3.7),
           "Same patient, three kidney trajectories, two doses (simulation)",
           "At the first dose you cannot tell which kidney she has. Both doses as 30-minute infusions", cap,
           "figures/aki_three_trajectories.png")
draw_table(c("tab", "std", "ei1", "ei2"),
           c("Renal-dosing table\n1 g q12h", "Standard dose\n1 g q8h", "2 g load, then\n1 g q8h over 3 h", "2 g load, then\n2 g q8h over 3 h"),
           c(col_red, col_grey, col_blue, col_blue), NULL,
           c(3.4, 2.4, 2.4, 2.4, 2.4),
           "In this simulation, a loading dose and extended infusion narrow the gap",
           "Same patient and kidneys as before. Left two columns: 30-minute infusions. Boxed: loading dose, then 3-hour infusions",
           paste(cap, "\nAmber: nearing 45 mg/L, a trough threshold proposed from retrospective data."),
           "figures/aki_three_trajectories_ei.png", emph = 4:5)
cat("tables written\n")
