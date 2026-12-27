\name{racing_price_performance}
\alias{racing_price_performance}
\title{How often runners at each starting price won, beside what the price said}
\description{
How often runners at each starting price won, beside what the price said.
}
\usage{
racing_price_performance(region = NULL, run_type = NULL, field_size = NULL, by = NULL,
  min_runs = NULL, course_id = NULL, date_from = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{run_type}{restrict to Flat, Hurdle, Chase or NH Flat.}
  \item{field_size}{2-7, 8-11, 12-15 or 16+, or one number of runners.}
  \item{by}{split by another dimension instead of price. Defaults to sp_band.}
  \item{min_runs}{drop rows with fewer runners than this. Defaults to 1.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/market/sp-performance}. Documentation: \url{https://apihorseracing.com/documentation/market-sp-performance}
}
