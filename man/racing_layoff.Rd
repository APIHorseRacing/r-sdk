\name{racing_layoff}
\alias{racing_layoff}
\title{How horses run by the days since their last run, across every race}
\description{
How horses run by the days since their last run, across every race.
}
\usage{
racing_layoff(region = NULL, run_type = NULL, min_runs = NULL, limit = NULL, order =
  NULL, date_from = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{run_type}{one run type.}
  \item{min_runs}{drop rows with fewer runners than this.}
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

Endpoint: \code{GET /v1/analysis/layoff}. Documentation: \url{https://apihorseracing.com/documentation/analysis-layoff}
}
