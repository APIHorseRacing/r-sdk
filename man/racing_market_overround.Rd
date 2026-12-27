\name{racing_market_overround}
\alias{racing_market_overround}
\title{The book percentage by field size, course, country or year}
\description{
The book percentage by field size, course, country or year.
}
\usage{
racing_market_overround(by = NULL, region = NULL, date_from = NULL, date_to = NULL,
  months = NULL)
}
\arguments{
  \item{by}{field_size, course, region, run_type, class or year. Defaults to field_size.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/market/overround}. Documentation: \url{https://apihorseracing.com/documentation/market-overround}
}
