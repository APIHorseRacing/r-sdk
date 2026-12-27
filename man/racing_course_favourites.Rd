\name{racing_course_favourites}
\alias{racing_course_favourites}
\title{How often the favourite wins at a course, by type of race, going, distance and more}
\description{
How often the favourite wins at a course, by type of race, going, distance and more.
}
\usage{
racing_course_favourites(course_id, run_type = NULL, field_size = NULL, by = NULL,
  min_runs = NULL, limit = NULL, order = NULL, date_from = NULL, date_to = NULL, months
  = NULL)
}
\arguments{
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{restrict to one run type.}
  \item{field_size}{2-7, 8-11, 12-15 or 16+, or one number of runners. Favourite performance depends heavily on how many it is beating.}
  \item{by}{how to split the answer: run_type, going, distance, field_size, class, year and the rest of the course statistics dimensions. Defaults to run_type.}
  \item{min_runs}{drop breakdown rows with fewer favourites than this. Defaults to 1.}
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

Endpoint: \code{GET /v1/courses/\{course_id\}/favourites}. Documentation: \url{https://apihorseracing.com/documentation/courses-favourites}
}
