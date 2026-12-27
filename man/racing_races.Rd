\name{racing_races}
\alias{racing_races}
\title{Races by date, country, course, type, going, class, distance or field size}
\description{
Races by date, country, course, type, going, class, distance or field size.
}
\usage{
racing_races(date_from = NULL, date_to = NULL, region = NULL, course_id = NULL, run_type
  = NULL, class = NULL, going = NULL, surface = NULL, distance = NULL, min_distance =
  NULL, max_distance = NULL, distance_band = NULL, handicap = NULL, min_runners = NULL,
  max_runners = NULL, result_available = NULL, limit = NULL, cursor = NULL, max = NULL)
}
\arguments{
  \item{date_from}{the first day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{date_to}{the last day, as \code{YYYY-MM-DD} or a \code{Date}.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{Flat, Hurdle, Chase or NH Flat. \code{racing_reference()} lists the values.}
  \item{class}{race class. Published in Britain and largely absent elsewhere.}
  \item{going}{exact match on the going as published. \code{racing_reference()} lists the values.}
  \item{surface}{Turf, Dirt, Polytrack and so on.}
  \item{distance}{races at this distance, such as 5f, 2m4f, 2m4f110y or 2400m. Courses publish the measured length, so it finds races within 55 yards either side: 2m4f finds 2m 4f 8y. Three figures or more before the m are metres, and 200m counts as one furlong.}
  \item{min_distance}{this distance or further, in the same form, such as 3m.}
  \item{max_distance}{this distance or shorter, in the same form, such as 6f.}
  \item{distance_band}{sprint (under 7f), mile (7f to under 1m 1f), middle (1m 1f to under 1m 6f) or staying (1m 6f and over). The same bands as a horse's form.}
  \item{handicap}{\code{TRUE} for handicaps only, \code{FALSE} for other races.}
  \item{min_runners}{smallest field to include.}
  \item{max_runners}{largest field to include.}
  \item{result_available}{\code{TRUE} for races already run, \code{FALSE} for those still to come.}
  \item{limit}{rows a page, up to 50.}
  \item{cursor}{\code{meta(x)$next_cursor} of the last answer.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/races/search}. Documentation: \url{https://apihorseracing.com/documentation/races-search}
}
