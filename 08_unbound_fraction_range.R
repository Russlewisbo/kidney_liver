# =============================================================================
# Assumed vs measured unbound fraction (fu) of highly bound beta-lactams in
# ICU patients. Every number is a published summary statistic (no simulation).
#   Ceftriaxone   reference: published binding 83-96 % -> fu 4-17 % (values tabulated in Wong 2013, AAC)
#                 ICU: median 33.0 %, IQR 20.2-44.5 %        (Schleibinger 2015, BJCP)
#   Flucloxacillin reference: fu 5 % assumed in routine TDM   (Wallenburg 2021; Moser 2021)
#                 ICU: range 7.0-71.7 %                       (Wallenburg 2021, JAC)
#                 S. aureus bacteraemia: range 1.1-64.7 %     (Moser 2021, JAC)
#   Ertapenem     healthy-volunteer plasma, same assay: ~20 % (Liebchen 2014, JAC)
#                 ICU: range 30.9-53.6 %                      (Liebchen 2014, JAC)
# NOTE: the bars mix IQR and range because that is what each paper reports;
# the statistic is printed on each bar.
# Layout: each drug is one block. The reference value is written under the
# drug name, on the same row as its grey marker, so it cannot be read as
# belonging to a neighbouring drug.
# =============================================================================
suppressPackageStartupMessages({library(dplyr); library(ggplot2)})

col_meas <- "#1f77b4"; col_ref <- "#4a4a4a"; col_name <- "#1f3a5f"

# one block per drug: name row, reference row (label under the name + grey marker), measured rows
blocks <- tribble(
  ~drug,            ~name_y, ~ref_y, ~ref_lo, ~ref_hi, ~ref_lab,
  "Ceftriaxone",     4.70,    4.32,    4,      17,     "literature value: 4-17%",
  "Flucloxacillin",  3.22,    2.84,    5,       5,     "assumed in TDM: 5%",
  "Ertapenem",       1.30,    0.92,   20,      20,     "healthy volunteers,\nsame assay: ~20%"
)

meas <- tribble(
  ~drug,            ~cohort,                                   ~lo,  ~hi,  ~mid, ~stat,          ~row,
  "Ceftriaxone",    "ICU (Schleibinger 2015)",                 20.2, 44.5, 33.0, "median, IQR",  3.90,
  "Flucloxacillin", "ICU (Wallenburg 2021)",                    7.0, 71.7, NA,   "range",        2.42,
  "Flucloxacillin", "S. aureus bacteraemia (Moser 2021)",       1.1, 64.7, NA,   "range",        1.98,
  "Ertapenem",      "ICU (Liebchen 2014)",                     30.9, 53.6, NA,   "range",        0.36
) |>
  mutate(lab = sprintf("%s: %s", cohort, stat))

bands <- tibble(ymin = c(3.62, 1.68, 0.06), ymax = c(4.98, 3.50, 1.58))
x_lab <- -3

p <- ggplot() +
  geom_rect(data = bands, aes(xmin = -Inf, xmax = Inf, ymin = ymin, ymax = ymax),
            fill = "#f3f6fa", color = NA) +
  geom_vline(xintercept = seq(0, 80, 20), color = "grey85", linewidth = 0.5) +
  # measured in patients
  geom_segment(data = meas, aes(x = lo, xend = hi, y = row, yend = row),
               linewidth = 7, color = col_meas, lineend = "butt", alpha = 0.85) +
  geom_point(data = filter(meas, !is.na(mid)), aes(x = mid, y = row),
             shape = 21, fill = "white", color = col_meas, size = 4.5, stroke = 1.6) +
  geom_text(data = meas, aes(x = hi + 1.5, y = row, label = lab),
            hjust = 0, size = 4.6, color = col_meas) +
  # reference value: grey marker, on the row of the label under the drug name
  geom_segment(data = filter(blocks, ref_lo < ref_hi),
               aes(x = ref_lo, xend = ref_hi, y = ref_y, yend = ref_y),
               linewidth = 3, color = col_ref) +
  geom_point(data = filter(blocks, ref_lo == ref_hi), aes(x = ref_lo, y = ref_y),
             shape = 18, size = 6, color = col_ref) +
  geom_text(data = blocks, aes(x = ref_hi + 1.5, y = ref_y, label = "reference"),
            hjust = 0, size = 4.0, color = col_ref, fontface = "italic") +
  # drug name with its reference value directly underneath
  geom_text(data = blocks, aes(x = x_lab, y = name_y, label = drug),
            hjust = 1, fontface = "bold", size = 5.6, color = col_name) +
  geom_text(data = blocks, aes(x = x_lab, y = ref_y + 0.13, label = ref_lab),
            hjust = 1, vjust = 1, size = 4.3, color = col_ref, lineheight = 0.95) +
  scale_x_continuous(breaks = seq(0, 80, 20), labels = \(x) paste0(x, "%"),
                     limits = c(-34, 117), expand = c(0, 0)) +
  scale_y_continuous(limits = c(0.02, 5.02), expand = c(0, 0)) +
  labs(x = "Unbound fraction of drug in plasma", y = NULL,
       caption = "Grey: reference value for that drug, stated under its name. Blue: measured in patients.") +
  theme_minimal(base_size = 17) +
  theme(panel.grid = element_blank(),
        axis.text.y = element_blank(),
        axis.title.x = element_text(hjust = 0.49, face = "bold"),
        plot.caption = element_text(hjust = 0, size = 12, color = "grey30"),
        plot.caption.position = "plot",
        plot.margin = margin(8, 8, 8, 8))

ggsave("figures/unbound_fraction_range.png", p, width = 12.5, height = 5.6, dpi = 300, bg = "white")
