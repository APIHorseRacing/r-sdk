\name{racing_horses_compare}
\alias{racing_horses_compare}
\title{Every race two to six horses have run in together, and who finished ahead}
\description{
Every race two to six horses have run in together, and who finished ahead.
}
\usage{
racing_horses_compare(ids)
}
\arguments{
  \item{ids}{two to six horse ids.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/compare}. Documentation: \url{https://apihorseracing.com/documentation/horses-compare}
}
