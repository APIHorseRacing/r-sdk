\name{racing_report}
\alias{racing_report}
\title{The written report of one race, with a line for every runner}
\description{
The written report of one race, with a line for every runner.
}
\usage{
racing_report(race_id)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Complete or Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/reports/\{race_id\}}. Documentation: \url{https://apihorseracing.com/documentation/reports-race}
}
