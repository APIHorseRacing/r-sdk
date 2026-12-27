\name{racing_breakdown}
\alias{racing_breakdown}
\title{The whole archive, split by country, going, surface, field size, days off, year and more}
\description{
The whole archive, split by country, going, surface, field size, days off, year and more.
}
\usage{
racing_breakdown(by = NULL, region = NULL, run_type = NULL, going = NULL, surface =
  NULL, field_size = NULL, sp_band = NULL, favourite = NULL, layoff = NULL, month =
  NULL, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL, date_to = NULL,
  months = NULL)
}
\arguments{
  \item{by}{split by region, run_type, going, surface, field_size, sp_band, favourite, layoff, year or month. Omit for one block.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{run_type}{one run type.}
  \item{going}{one going as published.}
  \item{surface}{one surface as published.}
  \item{field_size}{2-7, 8-11, 12-15 or 16+.}
  \item{sp_band}{odds-on to evens, 5/4 to 3/1, 7/2 to 7/1, 15/2 to 15/1, 16/1 and bigger, or unpriced.}
  \item{favourite}{\code{TRUE} for favourites only, \code{FALSE} for the rest.}
  \item{layoff}{days since the last run: 0-7, 8-27, 28-90, 91-180, 180+ or unknown.}
  \item{month}{one month of the year, 1 to 12, in every year of the window.}
  \item{min_runs}{drop rows with fewer runners than this. Defaults to 1.}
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

Endpoint: \code{GET /v1/analysis/breakdown}. Documentation: \url{https://apihorseracing.com/documentation/analysis-breakdown}
}
