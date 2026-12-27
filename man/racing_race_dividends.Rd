\name{racing_race_dividends}
\alias{racing_race_dividends}
\title{The dividends and prize money of a race, where they were published}
\description{
The dividends and prize money of a race, where they were published.
}
\usage{
racing_race_dividends(race_id)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/races/\{race_id\}/dividends}. Documentation: \url{https://apihorseracing.com/documentation/races-dividends}
}
