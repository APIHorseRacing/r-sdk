\name{racing_trainer_stats}
\alias{racing_trainer_stats}
\title{A trainer's record, whole or split by course, going, distance, jockey and more}
\description{
A trainer's record, whole or split by course, going, distance, jockey and more.
}
\usage{
racing_trainer_stats(trainer_id, by = NULL, min_runs = NULL, limit = NULL, order = NULL,
  date_from = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{trainer_id}{a trainer id, such as \code{tr_E25224}.}
  \item{by}{a breakdown dimension: course, region, run_type, distance, going, surface, class, year, month, draw, field_size, layoff, sp_band, jockey, owner or sire. Omit for the overall block.}
  \item{min_runs}{drop breakdown rows with fewer runs than this. Defaults to 1, but 30 is a more useful floor for anything you intend to act on.}
  \item{limit}{rows a page, up to 50.}
  \item{order}{\code{runs}, \code{wins} or \code{profit}, largest first, or \code{dim} for the order of the names. \code{runs} when left out.}
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}. The last twelve months are read when no dates are given.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{months}{the last so many months, 1 to 240, instead of dates.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/trainers/\{trainer_id\}/stats}. Documentation: \url{https://apihorseracing.com/documentation/trainers-stats}
}
