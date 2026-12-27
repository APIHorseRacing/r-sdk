\name{racing_reports}
\alias{racing_reports}
\title{Written race reports, newest first}
\description{
Written race reports, newest first.
}
\usage{
racing_reports(from = NULL, to = NULL, course = NULL, region = NULL, limit = NULL)
}
\arguments{
  \item{from}{earliest race date, YYYY-MM-DD.}
  \item{to}{latest race date, YYYY-MM-DD.}
  \item{course}{course name, or part of one.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{limit}{rows a page, up to 50.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Complete or Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/reports}. Documentation: \url{https://apihorseracing.com/documentation/reports-search}
}
