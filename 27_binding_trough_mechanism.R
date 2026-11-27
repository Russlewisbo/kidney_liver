# =============================================================================
# Section 3. What does hypoalbuminaemia do to the UNBOUND exposure of a highly
# bound, once-daily beta-lactam? A CONDITIONAL model, revised 27 Nov 2026 after
# the exchange in Clin Infect Dis (Gandia et al., doi 10.1093/cid/ciag757;
# reply Heil & Justo, doi 10.1093/cid/ciag758).
#
# MECHANISTIC SIMULATION - not data. Structural premise (Benet & Hoener 2002;
# Gandia 2023): for a restrictively cleared, low-extraction drug the UNBOUND
# clearance CLu belongs to the eliminating organ and does not change when
# binding changes.
#     CL   = fu x CLu          total clearance rises as fu rises
#     V    = Vb + fu x Vt      total volume rises as fu rises
#     AUCu = Dose / CLu        unbound AUC is independent of fu  (identity)
#     t1/2 = ln2 x V / CL      depends on how V moves RELATIVE to CL
# So with CLu held constant the unbound AUC is preserved whatever the albumin.
# Whether the unbound TROUGH falls depends on the half-life, and the half-life
# depends on what else changes with the albumin (extracellular volume, kidney
# function). The model therefore shows five scenarios, not one.
#
# Exemplar: ertapenem 1 g daily. ASSUMED BY ME: Vb 4 L, Vt 80 L, CLu 27.7 L/h,
# chosen so that fu = 0.05 reproduces a half-life of 4.0 h; fu 0.05 -> 0.15 for
# hypoalbuminaemia. MIC 0.5 mg/L (EUCAST ertapenem breakpoint, Enterobacterales).
# Scenarios for the hypoalbuminaemic patient (each ONE added change):
#   alone   nothing else changes                         (the original figure)
#   volume  tissue volume term x VT_X, chosen so that the half-life equals the
#           HL_ICU hours measured in ICU patients (Gandia 2026, Table 1:
#           4.15-4.71 h from total, 4.36-4.8 h from unbound concentrations)
#   aki     unbound clearance halved (kidney injury)
#   arc     unbound clearance x 1.5 (augmented renal clearance)
# Regimens: 1 g q24h and 500 mg q12h (same daily dose). The 12-hourly regimen is
# the one the IDSA guidance and both letters name as worth studying; it is not
# a licensed regimen and has no outcome data.
# Also written: figures/binding_trough_regimens.png (backup) - the same daily
# gram given five ways under the binding-only model. Theoretical illustration.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(tidyr); library(ggplot2); library(patchwork)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"
base_theme <- function(bs = 17) theme_minimal(base_size = bs) +
  theme(panel.grid.minor = element_blank(),
        plot.title = element_text(face = "bold", color = col_navy, size = bs * 0.95),
        plot.subtitle = element_text(color = col_dark, size = bs * 0.75),
        plot.margin = margin(6, 10, 4, 8))

Vb <- 4; Vt <- 80; CLu <- 27.7; MIC <- 0.5
fu_n <- 0.05; fu_l <- 0.15
HL_ICU <- 4.5                                   # h, measured in ICU patients (see header)
VT_X <- ((HL_ICU * fu_l * CLu / log(2)) - Vb) / (fu_l * Vt)   # multiplier on Vt that restores HL_ICU
dt <- 0.002; tg <- seq(0, 120, by = dt); last <- tg >= 96      # steady state, final 24 h

simulate <- function(fu, dose, tau, tinf, vt = Vt, clu = CLu) {
  V <- Vb + fu*vt; CL <- fu*clu; k <- CL/V
  starts <- seq(0, 119.9, by = tau)
  R <- numeric(length(tg)); for (s in starts) R <- R + ifelse(tg >= s & tg < s + tinf, dose/tinf, 0)
  A <- numeric(length(tg))
  for (i in 2:length(tg)) A[i] <- A[i-1] + dt*(R[i-1] - k*A[i-1])
  list(cu = fu*A/V, k = k, V = V, CL = CL)
}
summ <- function(s) {
  cu <- s$cu[last]
  c(ft = mean(cu > MIC), cmin = min(cu), cmax = max(cu), aucu = sum(cu)*dt, cavg = mean(cu), thalf = log(2)/s$k)
}

# ---- Panel A: 1 g q24h, binding-only model ----------------------------------
A_n <- simulate(fu_n, 1000, 24, 0.5); A_l <- simulate(fu_l, 1000, 24, 0.5)
sn <- summ(A_n); sl <- summ(A_l)
cat(sprintf("Binding-only model, 1 g q24h\n  fu %.2f: t1/2 %.1f h, CL %.2f L/h, V %.1f L | AUCu %.1f, Cu,avg %.2f, Cu,min %.3f, fT>MIC %.0f%%\n",
            fu_n, sn["thalf"], A_n$CL, A_n$V, sn["aucu"], sn["cavg"], sn["cmin"], 100*sn["ft"]))
cat(sprintf("  fu %.2f: t1/2 %.1f h, CL %.2f L/h, V %.1f L | AUCu %.1f, Cu,avg %.2f, Cu,min %.3f, fT>MIC %.0f%%\n",
            fu_l, sl["thalf"], A_l$CL, A_l$V, sl["aucu"], sl["cavg"], sl["cmin"], 100*sl["ft"]))
cat(sprintf("  AUCu ratio low/normal = %.3f; trough ratio = %.2f\n", sl["aucu"]/sn["aucu"], sl["cmin"]/sn["cmin"]))
cat(sprintf("Volume scenario: Vt x %.2f restores a half-life of %.1f h (total V %.1f L)\n", VT_X, HL_ICU, Vb + fu_l*Vt*VT_X))

# ---- Panel B: five scenarios x two regimens ----------------------------------
scen <- tribble(~id, ~lab, ~fu, ~vt, ~clu,
  "normal", "Albumin normal\n(reference)",                         fu_n, Vt,        CLu,
  "alone",  "Low albumin,\nnothing else changes",                  fu_l, Vt,        CLu,
  "volume", "Low albumin +\nexpanded extracellular volume",        fu_l, Vt*VT_X,   CLu,
  "aki",    "Low albumin +\nkidney injury (clearance halved)",     fu_l, Vt,        CLu*0.5,
  "arc",    "Low albumin +\naugmented clearance (x 1.5)",          fu_l, Vt,        CLu*1.5)
sc <- scen |> rowwise() |>
  mutate(q24 = list(summ(simulate(fu, 1000, 24, 0.5, vt, clu))),
         q12 = list(summ(simulate(fu,  500, 12, 0.5, vt, clu)))) |> ungroup() |>
  mutate(thalf = sapply(q24, \(x) x["thalf"]), aucu = sapply(q24, \(x) x["aucu"]),
         min24 = sapply(q24, \(x) x["cmin"]), min12 = sapply(q12, \(x) x["cmin"]),
         ft24 = 100*sapply(q24, \(x) x["ft"]), ft12 = 100*sapply(q12, \(x) x["ft"])) |>
  select(-q24, -q12) |> mutate(lab = factor(lab, rev(lab)))
print(as.data.frame(sc |> mutate(across(where(is.numeric), \(x) signif(x, 3))) |> select(-lab)), row.names = FALSE)
write.csv(sc |> mutate(lab = gsub("\n", " ", lab)), "figures/binding_trough_scenarios.csv", row.names = FALSE)

# ---- figure -----------------------------------------------------------------
tw <- tibble(t = tg[last] - 96, normal = A_n$cu[last], low = A_l$cu[last]) |>
  pivot_longer(-t, names_to = "alb", values_to = "cu")
pA <- ggplot(tw, aes(t, cu, color = alb)) +
  annotate("rect", xmin = 0, xmax = 24, ymin = 0.004, ymax = MIC, fill = "#fbeeee") +
  geom_hline(yintercept = sn["cavg"], linetype = "22", color = col_navy, linewidth = 0.9) +
  geom_hline(yintercept = MIC, color = col_red, linewidth = 0.8) +
  geom_line(linewidth = 1.3) +
  scale_color_manual(values = c(normal = col_blue, low = col_red), guide = "none") +
  scale_y_log10(limits = c(0.004, 30), breaks = c(0.01, 0.1, 0.5, 1, 5, 10),
                labels = c("0.01", "0.1", "0.5", "1", "5", "10")) +
  scale_x_continuous(breaks = seq(0, 24, 6), labels = \(x) paste0(x, " h"), expand = c(0.01, 0)) +
  annotate("text", x = 23.5, y = sn["cavg"]*1.5, hjust = 1, size = 4.4, color = col_navy, fontface = "bold",
           label = sprintf("Average unbound %.2f mg/L in both", sn["cavg"])) +
  annotate("text", x = 23.5, y = MIC*0.72, hjust = 1, size = 4.3, color = col_red, fontface = "bold",
           label = "MIC 0.5 mg/L") +
  annotate("text", x = 0.5, y = 0.085, hjust = 0, size = 4.2, color = col_blue, fontface = "bold", lineheight = 0.92,
           label = sprintf("Albumin normal, 5%% unbound\nhalf-life %.1f h, trough %.2f mg/L", sn["thalf"], sn["cmin"])) +
  annotate("text", x = 0.5, y = 0.014, hjust = 0, size = 4.2, color = col_red, fontface = "bold", lineheight = 0.92,
           label = sprintf("Albumin low, 15%% unbound\nhalf-life %.1f h, trough %.2f mg/L", sl["thalf"], sl["cmin"])) +
  labs(x = "Time through one dosing interval, steady state", y = "Unbound ertapenem (mg/L)",
       title = "Model: only binding changes",
       subtitle = "Ertapenem 1 g once daily; unbound clearance\nand tissue volume held constant") +
  base_theme(17)

pB <- ggplot(sc, aes(y = lab)) +
  annotate("rect", xmin = 0.0002, xmax = MIC, ymin = 0.4, ymax = 5.6, fill = "#fbeeee") +
  geom_vline(xintercept = MIC, color = col_red, linewidth = 0.8) +
  geom_segment(aes(x = min24, xend = min12, yend = lab), color = col_grey, linewidth = 1.3,
               arrow = arrow(length = unit(0.16, "cm"), type = "closed")) +
  geom_point(aes(x = min24, color = id == "normal"), size = 5.6) +
  geom_point(aes(x = min12, color = id == "normal"), size = 5.0, shape = 21, fill = "white", stroke = 1.6) +
  geom_text(aes(x = 9, label = sprintf("%.1f h", thalf)), hjust = 0.5, size = 4.4, color = col_dark) +
  annotate("text", x = 9, y = 5.75, hjust = 0.5, size = 4.1, color = col_dark, fontface = "bold", label = "half-life") +
  annotate("text", x = MIC*1.12, y = 0.52, hjust = 0, size = 3.9, color = col_red, fontface = "bold", label = "MIC") +
  scale_color_manual(values = c(`TRUE` = col_blue, `FALSE` = col_red), guide = "none") +
  scale_x_log10(limits = c(0.0002, 16), breaks = c(0.001, 0.01, 0.1, 0.5, 2),
                labels = c("0.001", "0.01", "0.1", "0.5", "2")) +
  scale_y_discrete(expand = expansion(add = c(0.7, 0.9))) +
  labs(x = "Unbound trough (mg/L, log scale)", y = NULL,
       title = "What comes with low albumin sets the trough",
       subtitle = "Filled: 1 g q24h. Open: 500 mg q12h, same daily dose.\nEach scenario is an assumption") +
  base_theme(17) + theme(panel.grid.major.y = element_blank(), plot.title.position = "plot",
                         axis.text.y = element_text(size = 12.5, color = col_navy, lineheight = 0.9))

p <- pA + pB + plot_layout(widths = c(1, 1.0)) +
  plot_annotation(caption = "Simulation, not data. Measured ertapenem half-life in ICU patients is 4.2 to 5.7 h, not the 2.7 h of the binding-only model (next slide).",
                  theme = theme_minimal(base_size = 17) +
                    theme(plot.caption = element_text(size = 12.5, color = col_dark, hjust = 0, margin = margin(t = 6))))
ggsave("figures/binding_trough_mechanism.png", p, width = 13.8, height = 6.3, dpi = 300, bg = "white")

# ---- backup figure: the same daily gram, five ways (binding-only model) ------
regs <- tribble(~lab, ~dose, ~tau, ~tinf,
  "1 g q24h",            1000,   24,  0.5,
  "500 mg q12h",          500,   12,  0.5,
  "333 mg q8h",        1000/3,    8,  0.5,
  "250 mg q6h",           250,    6,  0.5,
  "1 g/24 h continuous", 1000,   24, 24)
g <- regs |> rowwise() |>
  mutate(n_min = summ(simulate(fu_n, dose, tau, tinf))["cmin"],
         l_min = summ(simulate(fu_l, dose, tau, tinf))["cmin"],
         n_ft  = 100*summ(simulate(fu_n, dose, tau, tinf))["ft"],
         l_ft  = 100*summ(simulate(fu_l, dose, tau, tinf))["ft"]) |> ungroup() |>
  mutate(ratio = l_min/n_min, lab = factor(lab, rev(regs$lab)))
write.csv(g, "figures/binding_trough_regimens.csv", row.names = FALSE)
pR <- ggplot(g, aes(y = lab)) +
  annotate("rect", xmin = 0.004, xmax = MIC, ymin = 0.4, ymax = 5.75, fill = "#fbeeee") +
  geom_vline(xintercept = MIC, color = col_red, linewidth = 0.8) +
  geom_vline(xintercept = sn["cavg"], linetype = "22", color = col_navy, linewidth = 0.9) +
  geom_segment(aes(x = l_min, xend = n_min, yend = lab), color = col_grey, linewidth = 1.6) +
  geom_point(aes(x = n_min), color = col_blue, size = 6.2) +
  geom_point(aes(x = l_min), color = col_red, size = 4.0) +
  geom_text(aes(x = 3.4, label = sprintf("%.0f%% to %.0f%%", n_ft, l_ft)), hjust = 0, size = 4.4, color = col_dark) +
  annotate("text", x = 3.4, y = 5.62, hjust = 0, size = 4.2, color = col_dark, fontface = "bold", label = "fT>MIC") +
  scale_x_log10(limits = c(0.012, 26), breaks = c(0.02, 0.1, 0.5, 1.5), labels = c("0.02", "0.1", "0.5", "1.5")) +
  labs(x = "Unbound trough (mg/L, log scale)", y = NULL,
       title = "Binding-only model: the same gram a day, five ways to give it",
       subtitle = "Blue = albumin normal, red = albumin low. Theoretical illustration:\nonly 1 g q24h is a licensed regimen",
       caption = "Simulation, not data; unbound clearance and tissue volume held constant.\nDashed line: average unbound concentration, identical in every arm.") +
  base_theme(17) + theme(panel.grid.major.y = element_blank(),
                         axis.text.y = element_text(size = 14, color = col_navy),
                         plot.caption = element_text(size = 12, color = col_dark, hjust = 0))
ggsave("figures/binding_trough_regimens.png", pR, width = 11.5, height = 6.2, dpi = 300, bg = "white")
cat("figures written\n")
