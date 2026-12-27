\name{racing_race_result}
\alias{racing_race_result}
\title{The finishing order of one race}
\description{
The finishing order of one race, with those that did not finish, times, weather and prize money.
}
\usage{
racing_race_result(race_id)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/races/\{race_id\}/result}. Documentation: \url{https://apihorseracing.com/documentation/races-result}
}
