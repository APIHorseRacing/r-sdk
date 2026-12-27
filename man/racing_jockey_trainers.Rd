\name{racing_jockey_trainers}
\alias{racing_jockey_trainers}
\title{A jockey's record for each trainer}
\description{
A jockey's record for each trainer.
}
\usage{
racing_jockey_trainers(jockey_id, min_runs = NULL, limit = NULL, order = NULL, date_from
  = NULL, date_to = NULL, months = NULL)
}
\arguments{
  \item{jockey_id}{a jockey id, such as \code{jk_WZ2K1F}.}
  \item{min_runs}{drop yards with fewer rides than this. Defaults to 1.}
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

Endpoint: \code{GET /v1/jockeys/\{jockey_id\}/trainers}. Documentation: \url{https://apihorseracing.com/documentation/jockeys-trainers}
}
