\name{racing_horse_stats}
\alias{racing_horse_stats}
\title{A horse's record, whole or split by course, going, distance, jockey and more}
\description{
A horse's record, whole or split by course, going, distance, jockey and more.
}
\usage{
racing_horse_stats(horse_id, by = NULL, min_runs = NULL, months = NULL)
}
\arguments{
  \item{horse_id}{a horse id, such as \code{hs_14RMTTR}.}
  \item{by}{a breakdown dimension: course, region, run_type, distance, going, surface, class, year, month, draw, field_size, layoff, sp_band, trainer, jockey, owner or sire. Omit for the overall block.}
  \item{min_runs}{drop breakdown rows with fewer runs than this. Defaults to 1.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/\{horse_id\}/stats}. Documentation: \url{https://apihorseracing.com/documentation/horses-stats}
}
