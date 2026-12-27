\name{racing_racecards_today}
\alias{racing_racecards_today}
\title{Every meeting and race of today, grouped by course}
\description{
Every meeting and race of today, grouped by course.
}
\usage{
racing_racecards_today(region = NULL, course_id = NULL, run_type = NULL)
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
This call needs the Live, Complete or Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/racecards/today}. Documentation: \url{https://apihorseracing.com/documentation/racecards-today}
}
