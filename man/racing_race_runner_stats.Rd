\name{racing_race_runner_stats}
\alias{racing_race_runner_stats}
\title{For every runner of a race}
\description{
For every runner of a race: how its trainer does overall, lately, at the course and with the jockey, and how its draw does. Only racing before that day counts.
}
\usage{
racing_race_runner_stats(race_id, months = NULL, recent_days = NULL, as_of = NULL)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
  \item{months}{how many months of racing to read, 1 to 240, counted back from \code{as_of}. 12 when left out.}
  \item{recent_days}{how many days count as recent, 1 to 90, up to and including as_of. Defaults to 14.}
  \item{as_of}{the last day to count, YYYY-MM-DD. Defaults to the day before the race and cannot be later than that.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/races/\{race_id\}/runner-stats}. Documentation: \url{https://apihorseracing.com/documentation/races-runner-stats}
}
