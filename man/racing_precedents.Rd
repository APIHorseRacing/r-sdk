\name{racing_precedents}
\alias{racing_precedents}
\title{Races run under the same conditions as one you name}
\description{
Races run under the same conditions as one you name.
}
\usage{
racing_precedents(race_id = NULL, course_id = NULL, distance = NULL, going = NULL,
  run_type = NULL, class = NULL, field_size = NULL, limit = NULL, date_from = NULL,
  date_to = NULL, months = NULL)
}
\arguments{
  \item{race_id}{a race id, to find races like it. Or give \code{course_id} and \code{distance}.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{distance}{one distance.}
  \item{going}{one going.}
  \item{run_type}{one run type.}
  \item{class}{one class.}
  \item{field_size}{2-7, 8-11, 12-15 or 16+, or one number of runners.}
  \item{limit}{rows a page, up to 50.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/analysis/precedents}. Documentation: \url{https://apihorseracing.com/documentation/analysis-precedents}
}
