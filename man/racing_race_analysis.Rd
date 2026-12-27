\name{racing_race_analysis}
\alias{racing_race_analysis}
\title{One race in context}
\description{
One race in context: what its course and distance usually produce.
}
\usage{
racing_race_analysis(race_id)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/races/\{race_id\}/analysis}. Documentation: \url{https://apihorseracing.com/documentation/races-analysis}
}
