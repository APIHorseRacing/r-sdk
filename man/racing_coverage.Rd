\name{racing_coverage}
\alias{racing_coverage}
\title{How many races, runners and horses are held, and what your plan reads}
\description{
How many races, runners and horses are held, and what your plan reads.
}
\usage{
racing_coverage()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/meta/coverage}. Documentation: \url{https://apihorseracing.com/documentation/meta-coverage}
}
