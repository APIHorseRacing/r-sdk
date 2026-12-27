\name{racing_search}
\alias{racing_search}
\title{Horses, trainers, jockeys and courses by name, in one call}
\description{
Horses, trainers, jockeys and courses by name, in one call.
}
\usage{
racing_search(q, type = NULL, limit = NULL)
}
\arguments{
  \item{q}{at least two characters. Matched against names; a prefix match sorts above a match in the middle.}
  \item{type}{\code{horse}, \code{trainer}, \code{jockey} or \code{course}.}
  \item{limit}{rows of each type, up to 25. 10 when left out.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/search}. Documentation: \url{https://apihorseracing.com/documentation/search}
}
