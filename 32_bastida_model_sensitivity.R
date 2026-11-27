# =============================================================================
# Sensitivity of the hypothetical-patient simulation to the clearance model.
# The builds (26_...) and tables (30_aki_three_trajectories.R) use an
# ILLUSTRATIVE linear relationship set by the presenter:
#     CL = 2.4 + 0.0850 x CrCl   (L/h), calibrated to CL 8.35 L/h at CrCl 70.
# Bastida 2020 (J Antimicrob Chemother 75:3619; decompensated cirrhosis, n = 54)
# published a covariate model in which clearance is a POWER function of
# Cockcroft-Gault creatinine clearance and MELD:
#     CL = 8.35 x (CLCR / 77.1)^0.528 x (MELD / 18.7)^-0.547   (L/h);  V = 28.2 L (42.2 L with ACLF)
# NOTE - PROVISIONAL: the equation was reconstructed on 27 Nov 2026 from text
# excerpts of the publisher's page (the full text is closed access and could not
# be opened). Check it against the PDF before quoting it. MELD is held at the
# cohort median (18.7), so the MELD term equals 1; V is the non-ACLF value.
# Everything else (kidney trajectories, regimens, MIC 2 mg/L) is identical to
# 30_aki_three_trajectories.R. Output: a comparison table (printed and saved as
# figures/bastida_model_sensitivity.csv) and a backup figure.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(tidyr); library(ggplot2)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"
V <- 28.2; MIC <- 2
cl_linear <- function(crcl) 2.4 + (8.35 - 2.4)/70 * crcl
cl_power  <- function(crcl, meld = 18.7) 8.35 * (crcl/77.1)^0.528 * (meld/18.7)^-0.547
dt <- 0.001; tg <- seq(0, 48, by = dt)
crcl <- function(t, plateau) 20 + (plateau - 20)/(1 + exp(-(t - 22)/2.5))
rate_fun <- function(t, starts, dose, tinf) { r <- numeric(length(t)); for (s in starts) r <- r + ifelse(t >= s & t < s + tinf, dose/tinf, 0); r }
sim <- function(rate, plateau, clf) {
  A <- numeric(length(tg)); CLv <- clf(crcl(tg, plateau))
  for (i in 2:length(tg)) A[i] <- A[i-1] + dt * (rate[i-1] - CLv[i-1]/V * A[i-1])
  A/V
}
regs <- list(
  "Table dose\n1 g q12h"               = rate_fun(tg, seq(0, 47.9, by = 12), 1000, 0.5),
  "Standard dose\n1 g q8h"             = rate_fun(tg, seq(0, 47.9, by = 8), 1000, 0.5),
  "2 g load, then\n1 g q8h over 3 h"   = rate_fun(tg, 0, 2000, 0.5) + rate_fun(tg, seq(8, 47.9, by = 8), 1000, 3),
  "2 g load, then\n2 g q8h over 3 h"   = rate_fun(tg, 0, 2000, 0.5) + rate_fun(tg, seq(8, 47.9, by = 8), 2000, 3))
kid <- c("Does not recover\nCrCl stays 20" = 20, "Recovers to baseline\nCrCl 20 to 100" = 100, "Augmented clearance\nCrCl 20 to 160" = 160)
res <- expand.grid(kidney = names(kid), regimen = names(regs), model = c("linear", "power"), stringsAsFactors = FALSE) |> as_tibble()
res$below <- NA_real_; res$trough <- NA_real_
for (i in seq_len(nrow(res))) {
  C <- sim(regs[[res$regimen[i]]], kid[[res$kidney[i]]], if (res$model[i] == "linear") cl_linear else cl_power)
  res$below[i] <- sum(C[tg >= 0.5] <= MIC) * dt; res$trough[i] <- C[length(C)]
}
cat("Clearance (L/h) at CrCl 20 / 100 / 160:  linear", round(cl_linear(c(20, 100, 160)), 1), " | published power model", round(cl_power(c(20, 100, 160)), 1), "\n")
wide <- res |> mutate(across(c(below, trough), \(x) round(x, 1))) |>
  pivot_wider(names_from = model, values_from = c(below, trough))
print(as.data.frame(wide |> mutate(across(c(kidney, regimen), \(x) gsub("\n", " ", x)))), row.names = FALSE)
write.csv(wide |> mutate(across(c(kidney, regimen), \(x) gsub("\n", " ", x))), "figures/bastida_model_sensitivity.csv", row.names = FALSE)

lab <- function(b, t) ifelse(b >= 0.95, sprintf("%.0f h below", b), ifelse(b >= 0.05, "under 1 h below", sprintf("trough %.0f", t)))
d <- res |> mutate(txt = lab(below, trough), kidney = factor(kidney, rev(names(kid))), regimen = factor(regimen, names(regs)),
                   model = factor(model, c("linear", "power"), c("Presenter's linear clearance (as in the talk)", "Published power model (Bastida 2020)")),
                   fill = ifelse(below >= 0.95, "#f6dede", ifelse(below >= 0.05, "#fbeeee", "#eef4fb")),
                   colr = ifelse(below >= 0.05, col_red, col_navy))
p <- ggplot(d, aes(regimen, kidney)) +
  geom_tile(aes(fill = fill), color = "white", linewidth = 1.5) +
  geom_text(aes(label = txt, color = colr), size = 4.6, fontface = "bold") +
  facet_wrap(~model, nrow = 1) +
  scale_fill_identity() + scale_color_identity() + scale_x_discrete(position = "top") +
  labs(x = NULL, y = NULL,
       title = "Sensitivity: the gap narrows with the published clearance model but does not close",
       subtitle = "Red: hours below MIC 2 mg/L in the first 48 h. Blue: always above the MIC, with the 48-h trough (mg/L). Same kidneys and regimens in both panels",
       caption = "Simulation of one patient, not data. Published model: CL = 8.35 x (CrCl/77.1)^0.528, MELD held at the cohort median; equation reconstructed from publisher excerpts, to be checked against the PDF.") +
  theme_minimal(base_size = 16) +
  theme(panel.grid = element_blank(), strip.text = element_text(face = "bold", color = col_navy, size = 13.5),
        axis.text.x.top = element_text(size = 11.5, color = col_navy, face = "bold", lineheight = 0.9),
        axis.text.y = element_text(size = 12, color = col_navy, face = "bold", lineheight = 0.9),
        plot.title = element_text(face = "bold", color = col_navy, size = 16), plot.title.position = "plot",
        plot.subtitle = element_text(color = col_dark, size = 12), plot.caption = element_text(color = col_dark, size = 10.5, hjust = 0),
        plot.caption.position = "plot", panel.spacing = unit(1.2, "lines"))
ggsave("figures/bastida_model_sensitivity.png", p, width = 14.5, height = 5.4, dpi = 300, bg = "white")
cat("figure written\n")
