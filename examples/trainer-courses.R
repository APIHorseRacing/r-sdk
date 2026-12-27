# Where a trainer wins most, as a chart saved as trainer-courses.png. Needs the Analyst plan.
#
# Run: HORSE_RACING_API_KEY=... Rscript examples/trainer-courses.R tr_E25224
library(apihorseracing)

id <- c(commandArgs(trailingOnly = TRUE), "tr_E25224")[1]
record <- racing_trainer_courses(id, min_runs = 20)
courses <- record$course
if (!length(courses)) stop("No course with 20 runners or more.", call. = FALSE)
courses <- utils::tail(courses[order(courses$win_pct), ], 15)

png("trainer-courses.png", width = 1000, height = 800, res = 130)
par(mar = c(4, 9, 3, 1))
barplot(100 * courses$win_pct, names.arg = courses$course, horiz = TRUE, las = 1, xlab = "Won, %", main = record$trainer)
invisible(dev.off())
cat("Saved trainer-courses.png:", record$trainer, "at", nrow(courses), "courses\n")
