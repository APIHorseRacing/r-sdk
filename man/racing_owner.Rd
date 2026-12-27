\name{racing_owner}
\alias{racing_owner}
\title{An owner's runs, wins and horses}
\description{
An owner's runs, wins and horses.
}
\usage{
racing_owner(owner_id, names = NULL)
}
\arguments{
  \item{owner_id}{an owner id, such as \code{ow_1NWPCB4}.}
  \item{names}{\code{all} counts every name this owner has raced under together.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/owners/\{owner_id\}}. Documentation: \url{https://apihorseracing.com/documentation/owners}
}
