\name{racing_trainer_form}
\alias{racing_trainer_form}
\title{A trainer's runners, newest first}
\description{
A trainer's runners, newest first.
}
\usage{
racing_trainer_form(trainer_id, limit = NULL, cursor = NULL, date_from = NULL, date_to =
  NULL, months = NULL, max = NULL)
}
\arguments{
  \item{trainer_id}{a trainer id, such as \code{tr_E25224}.}
  \item{limit}{rows a page, up to 50.}
  \item{cursor}{\code{meta(x)$next_cursor} of the last answer.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/trainers/\{trainer_id\}/form}. Documentation: \url{https://apihorseracing.com/documentation/trainers-form}
}
