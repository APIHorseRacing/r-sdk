\name{racing_horse_layoff}
\alias{racing_horse_layoff}
\title{How a horse runs by the days since its last run}
\description{
How a horse runs by the days since its last run.
}
\usage{
racing_horse_layoff(horse_id)
}
\arguments{
  \item{horse_id}{a horse id, such as \code{hs_14RMTTR}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/\{horse_id\}/layoff}. Documentation: \url{https://apihorseracing.com/documentation/horses-layoff}
}
