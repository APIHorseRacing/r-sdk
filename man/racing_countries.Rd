\name{racing_countries}
\alias{racing_countries}
\title{Every country, with its number of races and what they carry}
\description{
Every country, with its number of races and what they carry.
}
\usage{
racing_countries()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/countries}. Documentation: \url{https://apihorseracing.com/documentation/countries}
}
