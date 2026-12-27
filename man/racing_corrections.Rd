\name{racing_corrections}
\alias{racing_corrections}
\title{Past days whose races were added, changed or removed, so you can read them again}
\description{
Past days whose races were added, changed or removed, so you can read them again.
}
\usage{
racing_corrections(country = NULL, changed_since = NULL, limit = NULL, cursor = NULL,
  since = NULL, from = NULL, max = NULL)
}
\arguments{
  \item{country}{one country code or several, such as FR,GER. \code{racing_countries()} lists the codes.}
  \item{changed_since}{only changes seen after this UTC time, as \code{YYYY-MM-DDTHH:MM:SSZ} or a \code{POSIXct}.}
  \item{limit}{rows a page, up to 50.}
  \item{cursor}{\code{meta(x)$next_cursor} of the last answer.}
  \item{since}{for the Great Britain list only: dates whose last_changed_utc is later than this.}
  \item{from}{for the Great Britain list only: dates after this one. Pass \code{meta(x)$next_from} for the next page.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/meta/corrections}. Documentation: \url{https://apihorseracing.com/documentation/meta-corrections}
}
