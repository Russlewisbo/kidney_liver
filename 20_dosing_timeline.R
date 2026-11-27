# =============================================================================
# Take-home slide. A continuously reassessed dosing pathway (revised 27 Nov 2026):
# loading dose now, optimised maintenance infusion, and reassessment of
# clearance and exposure FROM THE FIRST DAY - no fixed 48-hour rule.
# Author's synthesis - not data. The patient strip is the regimen chosen for the
# simulated patient (26_aki_recovery_animation.R, 30_aki_three_trajectories.R):
# escalation follows a MEASURED clearance of 160 mL/min, not the urine volume.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2)})
col_blue <- "#1f77b4"; col_grey <- "#9aa3ad"; col_navy <- "#1f3a5f"; col_dark <- "#4a4a4a"; col_red <- "#b03a3a"

steps <- tribble(~xmin, ~xmax, ~fill, ~head, ~body,
   0, 30, col_blue, "1  Loading dose, now",
     "Set by distribution volume,\nnot by the creatinine.\nIn septic shock, do not reduce it\nfor kidney dysfunction",
  35, 65, "#2b5f93", "2  Maintenance: prolonged infusion",
     "Avoid reflexive early reduction\nof a wide-index beta-lactam.\nWeigh under-exposure against the\ndrug's toxicity and the kidney's course",
  70, 100, col_navy, "3  Reassess from the first day",
     "Triggers: urine output returning,\npersistent anuria, RRT started or changed,\nnew neurological signs.\nThen adjust, up or down")
p <- ggplot() +
  geom_rect(data = steps, aes(xmin = xmin, xmax = xmax, ymin = 3.05, ymax = 3.6, fill = fill)) +
  geom_text(data = steps, aes(x = (xmin + xmax)/2, y = 3.325, label = head), color = "white", fontface = "bold", size = 5.1) +
  geom_rect(data = steps, aes(xmin = xmin, xmax = xmax, ymin = 1.55, ymax = 3.05), fill = "#f4f7fb", color = NA) +
  geom_text(data = steps, aes(x = (xmin + xmax)/2, y = 2.3, label = body), color = col_navy, size = 4.5, lineheight = 0.98) +
  scale_fill_identity() +
  annotate("segment", x = c(30.6, 65.6), xend = c(34.4, 69.4), y = 3.325, yend = 3.325, linewidth = 1.3, color = col_dark,
           arrow = arrow(length = unit(0.28, "cm"), type = "closed")) +
  # loop back from step 3 to step 2: reassessment is continuous
  annotate("curve", x = 85, xend = 50, y = 1.5, yend = 1.5, curvature = -0.18, linewidth = 1.1, color = col_dark,
           arrow = arrow(length = unit(0.28, "cm"), type = "closed")) +
  annotate("label", x = 67.5, y = 1.02, size = 4.2, color = col_dark, fill = "white", linewidth = 0, fontface = "bold",
           label = "repeat daily, and whenever clearance changes") +
  annotate("text", x = 50, y = 0.74, size = 4.3, color = col_navy, lineheight = 0.95,
           label = "Measure where you can: timed urinary creatinine clearance, cystatin C, delivered RRT dose, drug concentrations") +
  annotate("rect", xmin = 0, xmax = 100, ymin = -0.25, ymax = 0.55, fill = "#fbeeee", color = col_red, linewidth = 0.5) +
  annotate("text", x = 50, y = 0.15, size = 4.3, color = col_red, fontface = "bold", lineheight = 0.95,
           label = "Narrow-index drugs (vancomycin, aminoglycosides, polymyxins): individualise and measure from the first dose\nHighly bound drugs when albumin is low: interpret total concentrations with caution; measure unbound drug where available") +
  annotate("rect", xmin = 0, xmax = 100, ymin = -1.2, ymax = -0.4, fill = "#eef4fb", color = col_navy, linewidth = 0.5) +
  annotate("text", x = 50, y = -0.8, size = 4.3, color = col_navy, fontface = "bold", lineheight = 0.95,
           label = "Our simulated patient: meropenem 2 g load, then 1 g q8h over 3 h. Urine returns overnight: reassessed that day.\nMeasured clearance 160 mL/min: increased to 2 g q8h over 3 h. Had she stayed anuric: reduced earlier. One simulated regimen, not a protocol") +
  scale_x_continuous(limits = c(-0.5, 100.5), expand = c(0, 0)) +
  scale_y_continuous(limits = c(-1.25, 3.65), expand = c(0, 0)) +
  theme_void(base_size = 17) + theme(plot.margin = margin(8, 10, 8, 10))
ggsave("figures/dosing_timeline.png", p, width = 13, height = 6.6, dpi = 300, bg = "white")
