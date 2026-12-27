# One race: the conditions and the finishing order. Works on the free key for a race run yesterday.
#
# Run: HORSE_RACING_API_KEY=... Rscript examples/race-result.R rc_3158DA0
library(apihorseracing)

id <- c(commandArgs(trailingOnly = TRUE), "rc_3158DA0")[1]
race <- racing_race(id)
cat(race$course, race$date, race$time, "\n", race$name, "\n", race$distance, race$going, "\n\n")
order <- race$runners[order(race$runners$position), c("position", "horse", "jockey", "trainer")]
print(order, row.names = FALSE)
