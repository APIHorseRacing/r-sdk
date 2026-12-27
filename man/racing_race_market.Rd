\name{racing_race_market}
\alias{racing_race_market}
\title{The starting price of every runner in a race, and how it moved before the start}
\description{
The starting price of every runner in a race, and how it moved before the start.
}
\usage{
racing_race_market(race_id)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/races/\{race_id\}/market}. Documentation: \url{https://apihorseracing.com/documentation/races-market}
}
