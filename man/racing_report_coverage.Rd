\name{racing_report_coverage}
\alias{racing_report_coverage}
\title{How many written reports there are, by country and year}
\description{
How many written reports there are, by country and year.
}
\usage{
racing_report_coverage()
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/meta/reports}. Documentation: \url{https://apihorseracing.com/documentation/meta-reports}
}
