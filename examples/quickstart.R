# Yesterday's racing, course by course. Works on the free key.
#
# Run: HORSE_RACING_API_KEY=... Rscript examples/quickstart.R GB
library(apihorseracing)

region <- commandArgs(trailingOnly = TRUE)
meetings <- racing_results_yesterday(region = if (length(region)) region)
if (!nrow(meetings)) stop("No races were run yesterday.", call. = FALSE)
for (n in seq_len(nrow(meetings))) {
  cat("\n", meetings$course[n], ", ", meetings$region[n], "\n", sep = "")
  races <- meetings$races[[n]]
  cat(sprintf("  %s  %-10s %2d runners  %s\n", races$time, races$distance, races$runners, races$name), sep = "")
}
