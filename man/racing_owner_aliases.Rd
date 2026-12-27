\name{racing_owner_aliases}
\alias{racing_owner_aliases}
\title{Every name an owner has raced under, with its first and last day and number of runs}
\description{
Every name an owner has raced under, with its first and last day and number of runs.
}
\usage{
racing_owner_aliases(owner_id)
}
\arguments{
  \item{owner_id}{an owner id, such as \code{ow_1NWPCB4}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/owners/\{owner_id\}/aliases}. Documentation: \url{https://apihorseracing.com/documentation/owners-aliases}
}
