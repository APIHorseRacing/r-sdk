\name{racing_angles}
\alias{racing_angles}
\title{Any mix of filters, whole or split by one thing}
\description{
Any mix of filters, whole or split by one thing: age, draw, headgear, sire, trainer, distance and many more.
}
\usage{
racing_angles(by = NULL, handicap = NULL, age_band = NULL, headgear = NULL,
  first_time_headgear = NULL, distance_band = NULL, sire = NULL, dam = NULL, damsire =
  NULL, region = NULL, course_id = NULL, run_type = NULL, distance = NULL, going = NULL,
  class = NULL, field_size = NULL, sp_band = NULL, draw = NULL, layoff = NULL, favourite
  = NULL, market_position = NULL, min_price = NULL, max_price = NULL, min_runners =
  NULL, max_runners = NULL, min_layoff = NULL, max_layoff = NULL, surface = NULL,
  trainer_id = NULL, jockey_id = NULL, min_runs = NULL, min_expected = NULL, significant
  = NULL, order = NULL, limit = NULL, cursor = NULL, date_from = NULL, date_to = NULL,
  months = NULL, max = NULL)
}
\arguments{
  \item{by}{group the answer by course, region, run_type, distance, distance_band, going, surface, class, handicap, year, month, draw, field_size, layoff, sp_band, age_band, headgear, first_time_headgear, trainer, jockey, owner, sire, dam or damsire. Omit for one block.}
  \item{handicap}{\code{TRUE} for handicaps only, \code{FALSE} for other races.}
  \item{age_band}{the horse's age: 2, 3, 4, 5, 6 or 7+.}
  \item{headgear}{any, none, or one piece as published, such as Blinkers or Tongue strap.}
  \item{first_time_headgear}{\code{TRUE} for a horse's first run in headgear, or in the piece named by headgear; \code{FALSE} for later ones. Judged only from the runs held. At most three years at once, unless a trainer, jockey or parent is named.}
  \item{distance_band}{sprint, mile, middle or staying.}
  \item{sire}{only runners by this sire, by name, such as Frankel.}
  \item{dam}{only runners out of this dam, by name.}
  \item{damsire}{only runners whose dam is by this sire, by name.}
  \item{region}{one or more countries, such as \code{"GB"} or \code{c("GB", "IRE")}. \code{racing_countries()} lists the codes.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
  \item{run_type}{Flat, Hurdle, Chase or NH Flat.}
  \item{distance}{one distance as published.}
  \item{going}{one going as published.}
  \item{class}{one race class.}
  \item{field_size}{2-7, 8-11, 12-15 or 16+, or one number of runners.}
  \item{sp_band}{odds-on to evens, 5/4 to 3/1, 7/2 to 7/1, 15/2 to 15/1, or 16/1 and bigger.}
  \item{draw}{low, middle or high third of the stalls, or one stall number.}
  \item{layoff}{days since the last run: 0-7, 8-27, 28-90, 91-180, 180+ or unknown.}
  \item{favourite}{\code{TRUE} for favourites only, \code{FALSE} for the rest.}
  \item{market_position}{rank by price: 1 is the favourite, 2 the second favourite.}
  \item{min_price}{lowest starting price, decimal. Pair with max_price.}
  \item{max_price}{highest starting price, decimal.}
  \item{min_runners}{smallest field. Pair with max_runners.}
  \item{max_runners}{largest field.}
  \item{min_layoff}{fewest days since the last run. Pair with max_layoff.}
  \item{max_layoff}{most days since the last run.}
  \item{surface}{one surface as published.}
  \item{trainer_id}{a trainer id, such as \code{tr_E25224}.}
  \item{jockey_id}{a jockey id, such as \code{jk_WZ2K1F}.}
  \item{min_runs}{drop rows with fewer runners than this. Defaults to 1; 100 is sensible for anything you intend to believe.}
  \item{min_expected}{drop rows with fewer expected wins than this. It is 5 when the order is a_e or a_e_low, and 0 otherwise.}
  \item{significant}{\code{TRUE} for only the rows whose range leaves out 1.00.}
  \item{order}{\code{runs}, \code{wins}, \code{profit}, \code{a_e} or \code{a_e_low}, largest first, or \code{dim} for the order of the names. \code{a_e_low} is the lower end of the range, so a high figure from few runs does not lead.}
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
This call needs the Analyst plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/analysis/angles}. Documentation: \url{https://apihorseracing.com/documentation/analysis-angles}
}
