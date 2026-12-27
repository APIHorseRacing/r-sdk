\name{racing_course_going}
\alias{racing_course_going}
\title{How the ground changes what wins at a course}
\description{
How the ground changes what wins at a course.
}
\usage{
racing_course_going(course_id, run_type = NULL, min_runs = NULL, limit = NULL, order =
  NULL, date_from = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{restrict to Flat, Hurdle, Chase or NH Flat.}
  \item{min_runs}{drop goings with fewer runners than this. Defaults to 1.}
  \item{limit}{rows a page, up to 50.}
  \item{order}{\code{runs}, \code{wins} or \code{profit}, largest first, or \code{dim} for the order of the names. \code{runs} when left out.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/courses/\{course_id\}/going-record}. Documentation: \url{https://apihorseracing.com/documentation/courses-going-record}
}
