\name{racing_results_latest}
\alias{racing_results_latest}
\title{The races settled most recently, newest first}
\description{
The races settled most recently, newest first.
}
\usage{
racing_results_latest(limit = NULL)
}
\arguments{
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/results/latest}. Documentation: \url{https://apihorseracing.com/documentation/results-latest}
}
