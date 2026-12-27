\name{racing_race}
\alias{racing_race}
\title{One race in full}
\description{
One race in full: the conditions and every runner with its position, jockey, trainer and weight.
}
\usage{
racing_race(race_id)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/races/\{race_id\}}. Documentation: \url{https://apihorseracing.com/documentation/races}
}
