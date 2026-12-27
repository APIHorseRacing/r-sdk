\name{racing_reference}
\alias{racing_reference}
\title{The values that filters take}
\description{
The values that filters take: goings, classes, surfaces and types of race.
}
\usage{
racing_reference()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/reference}. Documentation: \url{https://apihorseracing.com/documentation/reference}
}
