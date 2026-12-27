\name{racing_upset}
\alias{racing_upset}
\title{Whether one race was an upset, and why}
\description{
Whether one race was an upset, and why.
}
\usage{
racing_upset(race_id, lang = NULL)
}
\arguments{
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
  \item{lang}{\code{en} or \code{de}, the language of the reasons.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/upsets/\{race_id\}}. Documentation: \url{https://apihorseracing.com/documentation/upsets-race}
}
