\name{racing_trainer}
\alias{racing_trainer}
\title{A trainer's runs, wins and number of horses}
\description{
A trainer's runs, wins and number of horses.
}
\usage{
racing_trainer(trainer_id, date_from = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{trainer_id}{a trainer id, such as \code{tr_E25224}.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/trainers/\{trainer_id\}}. Documentation: \url{https://apihorseracing.com/documentation/trainers}
}
