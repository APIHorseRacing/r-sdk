\name{racing_standard_times}
\alias{racing_standard_times}
\title{The median winning time at a course, for each distance}
\description{
The median winning time at a course, for each distance.
}
\usage{
racing_standard_times(course_id, run_type = NULL, going = NULL, date_from = NULL,
  date_to = NULL, months = NULL)
}
\arguments{
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{restrict to one run type.}
  \item{going}{restrict to one going. A standard time without a going is close to meaningless on turf.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/courses/\{course_id\}/standard-times}. Documentation: \url{https://apihorseracing.com/documentation/courses-standard-times}
}
