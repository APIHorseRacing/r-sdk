\name{racing_racecards_upcoming}
\alias{racing_racecards_upcoming}
\title{Races of the next few days}
\description{
Races of the next few days. Name horses, trainers, jockeys or owners to get only their runners.
}
\usage{
racing_racecards_upcoming(days = NULL, horse_id = NULL, trainer_id = NULL, jockey_id =
  NULL, owner_id = NULL, course_id = NULL, region = NULL, run_type = NULL, cursor =
  NULL, max = NULL)
}
\arguments{
  \item{days}{how many days to read, 1 to 7, today included. Defaults to 3, or to 7 for a list of runners.}
  \item{horse_id}{one or more horse ids, up to 50, for their runners only.}
  \item{trainer_id}{one or more trainer ids, up to 50, for their runners only.}
  \item{jockey_id}{one or more jockey ids, up to 50, for their runners only.}
  \item{owner_id}{one or more owner ids, up to 50, for their runners only, under every name recorded for them.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{run_type}{only this kind of race, such as Flat or Chase, or several. It narrows the list of races, not a list of runners.}
  \item{cursor}{for a list of runners: \code{meta(x)$next_cursor} of the last answer.}
  \item{max}{how many rows to read in all, asking for further pages as needed. One page when left out, and \code{Inf} for every row.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs the Live, Complete or Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/racecards/upcoming}. Documentation: \url{https://apihorseracing.com/documentation/racecards-upcoming}
}
