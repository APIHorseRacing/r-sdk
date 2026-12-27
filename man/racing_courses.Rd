\name{racing_courses}
\alias{racing_courses}
\title{Every course, with its first and last meeting and number of races}
\description{
Every course, with its first and last meeting and number of races.
}
\usage{
racing_courses(region = NULL, country = NULL)
}
\arguments{
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{country}{a country code finer than \code{region}: \code{Scot} and \code{Wale} are both within \code{GB}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/courses}. Documentation: \url{https://apihorseracing.com/documentation/courses}
}
