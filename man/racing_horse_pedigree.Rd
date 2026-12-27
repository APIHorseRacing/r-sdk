\name{racing_horse_pedigree}
\alias{racing_horse_pedigree}
\title{A horse's sire, dam and dam's sire, and others by the same sire}
\description{
A horse's sire, dam and dam's sire, and others by the same sire.
}
\usage{
racing_horse_pedigree(horse_id)
}
\arguments{
  \item{horse_id}{a horse id, such as \code{hs_14RMTTR}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/\{horse_id\}/pedigree}. Documentation: \url{https://apihorseracing.com/documentation/horses-pedigree}
}
