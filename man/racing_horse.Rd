\name{racing_horse}
\alias{racing_horse}
\title{A horse's career record and pedigree}
\description{
A horse's career record and pedigree.
}
\usage{
racing_horse(horse_id)
}
\arguments{
  \item{horse_id}{a horse id, such as \code{hs_14RMTTR}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/\{horse_id\}}. Documentation: \url{https://apihorseracing.com/documentation/horses}
}
