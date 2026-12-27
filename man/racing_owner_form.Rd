\name{racing_owner_form}
\alias{racing_owner_form}
\title{An owner's runs, newest first, with the horse, trainer and jockey}
\description{
An owner's runs, newest first, with the horse, trainer and jockey.
}
\usage{
racing_owner_form(owner_id, last_n = NULL, from = NULL, to = NULL, course_id = NULL,
  run_type = NULL, limit = NULL, cursor = NULL, names = NULL, max = NULL)
}
\arguments{
  \item{owner_id}{an owner id, such as \code{ow_1NWPCB4}.}
  \item{last_n}{only the most recent runs that match, 1 to 50: last_n=10 for the last ten. It takes the place of limit.}
  \item{from}{first day, YYYY-MM-DD. With no dates the last twelve months are read. date_from means the same.}
  \item{to}{last day, YYYY-MM-DD. date_to means the same.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{only this kind of race, such as Flat, Hurdle or Chase. \code{racing_reference()} lists the values.}
  \item{limit}{rows a page, up to 50.}
  \item{cursor}{\code{meta(x)$next_cursor} of the last answer.}
  \item{names}{\code{all} counts every name this owner has raced under together.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/owners/\{owner_id\}/form}. Documentation: \url{https://apihorseracing.com/documentation/owners-form}
}
