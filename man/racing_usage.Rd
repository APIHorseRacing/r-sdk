\name{racing_usage}
\alias{racing_usage}
\title{Your calls and errors, day by day and by endpoint}
\description{
Your calls and errors, day by day and by endpoint.
}
\usage{
racing_usage(days = NULL)
}
\arguments{
  \item{days}{how many days by_day goes back, 1 to 90. Defaults to 30. The totals, by_endpoint and refused cover this month.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/account/usage}. Documentation: \url{https://apihorseracing.com/documentation/account-usage}
}
