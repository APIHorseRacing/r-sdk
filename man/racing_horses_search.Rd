\name{racing_horses_search}
\alias{racing_horses_search}
\title{Horses by name, with their career totals}
\description{
Horses by name, with their career totals.
}
\usage{
racing_horses_search(q, limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{q}{at least two characters, matched against the name. A prefix match sorts above a match in the middle.}
  \item{limit}{rows a page, up to 50.}
  \item{cursor}{\code{meta(x)$next_cursor} of the last answer.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/search}. Documentation: \url{https://apihorseracing.com/documentation/horses-search}
}
