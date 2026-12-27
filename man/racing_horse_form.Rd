\name{racing_horse_form}
\alias{racing_horse_form}
\title{A horse's runs, newest first}
\description{
A horse's runs, newest first.
}
\usage{
racing_horse_form(horse_id, last_n = NULL, from = NULL, to = NULL, going = NULL,
  distance_band = NULL, course_id = NULL, limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{horse_id}{a horse id, such as \code{hs_14RMTTR}.}
  \item{last_n}{only the most recent runs that match, 1 to 50: last_n=6 for the last six. It takes the place of limit.}
  \item{from}{first day, YYYY-MM-DD. date_from means the same.}
  \item{to}{last day, YYYY-MM-DD. date_to means the same.}
  \item{going}{the going, such as Soft, or several, such as Soft,Heavy. A plain word also finds the same going with a number or a note after it: Soft finds Soft 5 and Soft (Heavy in places), but not Good to Soft.}
  \item{distance_band}{sprint (under 7f), mile (7f to under 1m 1f), middle (1m 1f to under 1m 6f) or staying (1m 6f and over). 200m counts as one furlong.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{limit}{rows a page, up to 50.}
  \item{cursor}{\code{meta(x)$next_cursor} of the last answer.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/horses/\{horse_id\}/form}. Documentation: \url{https://apihorseracing.com/documentation/horses-form}
}
