\name{racing_upsets}
\alias{racing_upsets}
\title{The biggest shocks of a day}
\description{
The biggest shocks of a day, or of up to 7 days, with a score from 0 to 100 and the reasons in plain words.
}
\usage{
racing_upsets(date = NULL, from = NULL, to = NULL, region = NULL, min_score = NULL,
  limit = NULL, lang = NULL)
}
\arguments{
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{from}{first day of a range, YYYY-MM-DD. A range covers at most 7 days. Given without to, it means that one day.}
  \item{to}{last day of a range, YYYY-MM-DD. Given without from, it means that one day.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{min_score}{lowest shock_score to include, 0 to 100. Defaults to 0, which lists every upset.}
  \item{limit}{rows a page, up to 50.}
  \item{lang}{\code{en} or \code{de}, the language of the reasons.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/upsets}. Documentation: \url{https://apihorseracing.com/documentation/upsets}
}
