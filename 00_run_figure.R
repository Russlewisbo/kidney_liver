# =============================================================================
# Render figure scripts with the deck typeface (Helvetica) on any machine:
#     Rscript 00_run_figure.R 27_binding_trough_mechanism.R [more scripts ...]
# It sets the font family used by themes and text annotations, then sources
# each script unchanged. Font lookup order: (1) an installed "Helvetica";
# (2) an installed "Arial"; (3) the machine default sans font.
# Scripts that hard-code base_family = "sans" are redirected to the deck font.
# =============================================================================
args <- commandArgs(trailingOnly = TRUE)
suppressPackageStartupMessages(library(ggplot2))
fam <- ""
if (requireNamespace("systemfonts", quietly = TRUE)) {
  have <- unique(systemfonts::system_fonts()$family)
  for (cand in c("Helvetica", "Arial")) if (cand %in% have) { fam <- cand; break }
}
deck_family <- function(f) if (is.null(f) || identical(f, "") || identical(f, "sans")) fam else f
theme_minimal <- function(base_size = 11, base_family = fam, ...) ggplot2::theme_minimal(base_size = base_size, base_family = deck_family(base_family), ...)
theme_void    <- function(base_size = 11, base_family = fam, ...) ggplot2::theme_void(base_size = base_size, base_family = deck_family(base_family), ...)
update_geom_defaults("text",  list(family = fam))
update_geom_defaults("label", list(family = fam))
for (f in args) { cat("== ", f, " (font: ", if (nzchar(fam)) fam else "default", ")\n", sep = ""); source(f, echo = FALSE) }
