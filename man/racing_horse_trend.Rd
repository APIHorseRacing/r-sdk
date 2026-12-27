\name{racing_horse_trend}
\alias{racing_horse_trend}
\title{Each run measured against what was expected of the horse, with a rolling average}
\description{
Each run measured against what was expected of the horse, with a rolling average.
}
\usage{
racing_horse_trend(horse_id, window = NULL)
}
\arguments{
  \item{horse_id}{a horse id, such as \code{hs_14RMTTR}.}
  \item{window}{runs per rolling window, 3 to 20. Defaults to 6. rolling on each run is the average of above_market over that many runs, and the summary covers the last window.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/\{horse_id\}/trend}. Documentation: \url{https://apihorseracing.com/documentation/horses-trend}
}
