\name{racing_catalogue}
\alias{racing_catalogue}
\title{Every country year by year}
\description{
Every country year by year: its races, and the share of them that carry each field.
}
\usage{
racing_catalogue(country = NULL)
}
\arguments{
  \item{country}{one country code or several, such as GB or GB,IRE. \code{racing_countries()} lists the codes. Every country when left out.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/meta/catalogue}. Documentation: \url{https://apihorseracing.com/documentation/meta-catalogue}
}
