\name{racing_course_casualties}
\alias{racing_course_casualties}
\title{How often horses fail to finish at a course, by type of race}
\description{
How often horses fail to finish at a course, by type of race.
}
\usage{
racing_course_casualties(course_id, run_type = NULL, going = NULL, date_from = NULL,
  date_to = NULL, months = NULL)
}
\arguments{
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{restrict to Hurdle, Chase or NH Flat. Casualties in flat racing are rare enough to be uninformative.}
  \item{going}{restrict to one going.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/courses/\{course_id\}/casualties}. Documentation: \url{https://apihorseracing.com/documentation/courses-casualties}
}
