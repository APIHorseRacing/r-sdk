\name{racing_market_movers}
\alias{racing_market_movers}
\title{Whether runners whose price moved did better or worse than others}
\description{
Whether runners whose price moved did better or worse than others.
}
\usage{
racing_market_movers(direction = NULL, min_move = NULL, limit = NULL, region = NULL,
  run_type = NULL, date_from = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{direction}{shortened or drifted: which runners are listed under examples. Omit for the biggest moves either way. by_movement always covers both.}
  \item{min_move}{smallest move to include, as a share of the opening price. 0.25 is a quarter shorter or longer. Leaves smaller moves out of by_movement and examples.}
  \item{limit}{how many examples, up to 50.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{run_type}{restrict to one run type.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/market/movers}. Documentation: \url{https://apihorseracing.com/documentation/market-movers}
}
