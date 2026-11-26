# =============================================================================
# Final build of the hypothetical-patient slide: the SAME patient and the SAME
# models as 26_aki_recovery_animation.R, run for three kidneys and two doses.
# THE POINT: the two dosing errors are not symmetrical. If the kidney recovers,
# the table dose under-doses her; if it does not, the full dose over-exposes her
# only modestly for 48 h: troughs about 20 mg/L against a 45 mg/L threshold.
#
# MECHANISTIC SIMULATION OF ONE PATIENT - not data, no variability.
# Kidney: measured CrCl = 20 + (plateau - 20) / (1 + exp(-(t - 22) / 2.5)).
#   No recovery: plateau 20 (stays anuric/oliguric).
#   Recovery to baseline: plateau 100 (returns her baseline creatinine 0.8).
#   Augmented clearance: plateau 160 (the trajectory in builds 1-6).
# Meropenem: V 28.2 L (Bastida 2020), CL = 2.4 + 0.085 x CrCl L/h, MIC 2 mg/L.
# Regimens: TABLE 1 g q12h over 30 min.
#           FULL  2 g load over 30 min, then 1 g q8h over 3 h.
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
r_tab  <- rate_fun(tg, seq(0, 47.9, by = 12), 1000, 0.5)
r_full <- rate_fun(tg, 0, 2000, 0.5) + rate_fun(tg, seq(8, 47.9, by = 8), 1000, 3)

scen <- tibble(plateau = c(20, 100, 160),
               name = c("Kidney does not recover", "Recovers to her baseline", "Recovers into augmented clearance"),
               sub  = c("CrCl stays 20 mL/min", "CrCl 20 to 100 mL/min", "CrCl 20 to 160 mL/min (builds 1-6)"))
res <- lapply(seq_len(nrow(scen)), function(k) {
  tibble(t = tg, Table = sim(r_tab, scen$plateau[k]), Full = sim(r_full, scen$plateau[k]), k = k)
}) |> bind_rows()

post <- res$t >= 0.5
summ <- res |> filter(t >= 0.5) |> group_by(k) |>
  summarise(below_tab = sum(Table <= MIC)*dt, below_full = sum(Full <= MIC)*dt,
            ft_tab_24_48  = 100*mean(Table[t >= 24] > MIC), ft_full_24_48 = 100*mean(Full[t >= 24] > MIC),
            min_full_24_48 = min(Full[t >= 24]), max_full = max(Full),
            trough_full_48 = Full[n()], trough_tab_48 = Table[n()], .groups = "drop")
print(as.data.frame(summ |> mutate(across(-k, \(x) round(x, 1)))))

scen <- scen |> mutate(k = row_number()) |> left_join(summ, by = "k") |>
  mutate(facet = factor(paste0(name, "\n", sub), levels = paste0(name, "\n", sub)),
         note = c(
           sprintf("Troughs: full dose %.0f mg/L, table dose %.0f mg/L.\nBoth above MIC; the full dose stays under\nthe 45 mg/L trough threshold for toxicity", trough_full_48[1], trough_tab_48[1]),
           sprintf("Hours below MIC in 48 h:\ntable dose %.0f h, full dose %.0f h", below_tab[2], below_full[2]),
           sprintf("Hours below MIC in 48 h:\ntable dose %.0f h, full dose %.0f h.\nFull dose is not enough: follow the urine up", below_tab[3], below_full[3])),
         verdict = c("Cost of the full dose: modest", "Cost of the table dose: real", "Cost of the table dose: large"),
         vcol = c(col_blue, col_red, col_red))
long <- res |> filter(t >= 0.01, abs((t*1000) %% 20) < 1e-6) |>
  pivot_longer(c(Table, Full), names_to = "regimen", values_to = "C") |>
  left_join(scen |> select(k, facet), by = "k") |>
  mutate(regimen = factor(regimen, c("Table", "Full"),
                          c("Renal-dosing table: 1 g q12h", "Full dose: 2 g load, then 1 g q8h over 3 h")))

p <- ggplot(long, aes(t, C)) +
  annotate("rect", xmin = 0, xmax = 48, ymin = 0.25, ymax = MIC, fill = "#fbeeee") +
  geom_hline(yintercept = MIC, color = col_red, linewidth = 0.7) +
  geom_hline(yintercept = TOX, color = col_dark, linewidth = 0.6, linetype = "dashed") +
  geom_line(aes(color = regimen), linewidth = 1.05) +
  geom_text(data = scen, aes(x = 47.5, y = TOX*1.32, label = "toxicity threshold (trough) 45 mg/L"), hjust = 1, size = 3.7, color = col_dark) +
  geom_text(data = scen, aes(x = 47.5, y = MIC*1.3, label = "MIC 2"), hjust = 1, size = 3.7, color = col_red, fontface = "bold") +
  geom_label(data = scen, aes(x = 1, y = 0.31, label = note), hjust = 0, vjust = 0, size = 4.0, lineheight = 0.92,
             color = col_navy, fill = "white", label.r = unit(0, "pt"), label.size = 0.3) +
  geom_text(data = filter(scen, vcol == col_blue), aes(x = 24, y = 300, label = verdict), color = col_blue, size = 5.4, fontface = "bold") +
  geom_text(data = filter(scen, vcol == col_red), aes(x = 24, y = 300, label = verdict), color = col_red, size = 5.4, fontface = "bold") +
  facet_wrap(~facet, nrow = 1) +
  scale_color_manual(values = c(col_red, col_blue), name = NULL) +
  scale_y_log10(limits = c(0.25, 420), breaks = c(0.5, 2, 10, 45, 100), labels = c("0.5", "2", "10", "45", "100")) +
  scale_x_continuous(limits = c(0, 48), breaks = seq(0, 48, 12), labels = c("0", "12", "24", "36", "48 h"), expand = c(0.01, 0)) +
  labs(x = "Time from the first dose", y = "Meropenem (mg/L)",
       title = "Same patient, three kidneys, two doses: the two errors do not cost the same",
       subtitle = "At the first dose you cannot tell which kidney she has. Mechanistic simulation, not data") +
  theme_minimal(base_size = 17) +
  theme(panel.grid.minor = element_blank(), legend.position = "bottom", legend.text = element_text(size = 14.5),
        plot.title = element_text(face = "bold", color = col_red, size = 16.2),
        plot.subtitle = element_text(color = col_dark, size = 12.8),
        strip.text = element_text(face = "bold", color = col_navy, size = 13.5, lineheight = 0.95),
        panel.spacing = unit(1.1, "lines"), plot.margin = margin(6, 10, 4, 8))
ggsave("figures/aki_three_trajectories.png", p, width = 12.5, height = 6.6, dpi = 300, bg = "white")
cat("figure written\n")
