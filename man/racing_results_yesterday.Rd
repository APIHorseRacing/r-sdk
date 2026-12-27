\name{racing_results_yesterday}
\alias{racing_results_yesterday}
\title{Every race run yesterday, at each course's own day, grouped into meetings}
\description{
Every race run yesterday, at each course's own day, grouped into meetings.
}
\usage{
racing_results_yesterday(region = NULL, course_id = NULL, run_type = NULL)
}
\arguments{
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{only this kind of race, such as Flat, Hurdle, Chase or NH Flat, or several. \code{racing_reference()} lists them.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/results/yesterday}. Documentation: \url{https://apihorseracing.com/documentation/results-yesterday}
}
