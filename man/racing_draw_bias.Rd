\name{racing_draw_bias}
\alias{racing_draw_bias}
\title{How low, middle and high stalls do at a course, for each distance}
\description{
How low, middle and high stalls do at a course, for each distance.
}
\usage{
racing_draw_bias(course_id, distance = NULL, min_runners = NULL, going = NULL, date_from
  = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{distance}{restrict to one distance as published, e.g. 5f. Strongly recommended; omitting it averages away the effect you are looking for.}
  \item{min_runners}{smallest field to include. 2 to 40. Defaults to 6, because a draw cannot matter in a field of four.}
  \item{going}{restrict to one going. Draw effects on turf often depend on the ground.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/courses/\{course_id\}/draw-bias}. Documentation: \url{https://apihorseracing.com/documentation/courses-draw-bias}
}
