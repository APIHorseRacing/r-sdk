\name{racing_meetings}
\alias{racing_meetings}
\title{One row for each course racing on a day, with its going and number of races}
\description{
One row for each course racing on a day, with its going and number of races.
}
\usage{
racing_meetings(date)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/meetings/\{date\}}. Documentation: \url{https://apihorseracing.com/documentation/meetings}
}
