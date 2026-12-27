\name{racing_racecard_changes}
\alias{racing_racecard_changes}
\title{Every non-runner and change to a card before the start, with the time it was seen}
\description{
Every non-runner and change to a card before the start, with the time it was seen.
}
\usage{
racing_racecard_changes(since = NULL, date = NULL, race_id = NULL, region = NULL,
  change_type = NULL, limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{since}{changes seen after this UTC time, as \code{YYYY-MM-DDTHH:MM:SSZ} or a \code{POSIXct}, up to 31 days back. The last 24 hours when left out.}
  \item{date}{a day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{race_id}{a race id, such as \code{rc_3158DA0}.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{change_type}{one or more of \code{non_runner}, \code{reinstated}, \code{runner_added}, \code{runner_removed}, \code{abandoned} and \code{changed}.}
  \item{limit}{rows a page, up to 50.}
  \item{cursor}{\code{meta(x)$next_cursor} of the last answer.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/racecards/changes}. Documentation: \url{https://apihorseracing.com/documentation/racecards-changes}
}
