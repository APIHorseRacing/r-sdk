# Horse Racing API: R client

The official R client for the [Horse Racing API](https://apihorseracing.com): horse racing results, racecards, form, pedigrees, draw bias, standard times and statistics for horses, trainers, jockeys and courses in 37 countries, as data frames.

[Website](https://apihorseracing.com) · [Documentation](https://apihorseracing.com/documentation) · [Get a free key](https://apihorseracing.com) · [Plans](https://apihorseracing.com/pricing) · [Support](https://apihorseracing.com/support)

```r
library(apihorseracing)

racing_key("your key")
yesterday <- racing_results_yesterday(region = c("GB", "IRE", "FR"))
yesterday[, c("course", "region", "going")]
```

That runs on the free key.

## Contents

- [What the data covers](#what-the-data-covers)
- [Install](#install)
- [Quick start](#quick-start)
- [What the free key opens](#what-the-free-key-opens)
- [Recipes](#recipes): [every race of a day in one table](#every-race-of-a-day-in-one-table) · [a horse's form](#a-horses-form) · [draw bias](#draw-bias) · [standard times](#standard-times) · [trainers and jockeys](#trainers-and-jockeys) · [ask your own question](#ask-your-own-question) · [find races](#find-races) · [who runs next](#who-runs-next)
- [Every endpoint](#every-endpoint)
- [Paging](#paging)
- [Errors](#errors)
- [Limits and retries](#limits-and-retries)
- [Settings](#settings)
- [Questions](#questions)

## What the data covers

| | |
|---|---|
| **Results** | More than 980,000 races and 5 million runners since January 2017, in 37 countries |
| **Racecards** | Today and up to a week ahead, with non-runners and changes as they are seen |
| **Horses** | More than 370,000, with career records, form and pedigree |
| **Trainers, jockeys, owners** | Records, recent runners, and who does well with whom and where |
| **Courses** | Draw bias, standard times, the effect of the going, and how often horses fail to finish |
| **Conditions** | Going, surface, distance and class, and the weather at the start for many races |
| **Prices** | Starting prices, and how they moved before the start |

Great Britain, Ireland, France, Germany, the United States, Australia, Japan and Hong Kong are among the countries. Some publish more than others: `racing_catalogue()` says, country by country and year by year, what share of the races carry each field.

## Install

```r
install.packages("remotes")
remotes::install_github("APIHorseRacing/r-sdk")
```

R 4.0 or newer. It uses [curl](https://cran.r-project.org/package=curl) and [jsonlite](https://cran.r-project.org/package=jsonlite), and nothing else.

## Quick start

1. Get a [free key](https://apihorseracing.com). No card is needed.
2. Give it once in each session with `racing_key("your key")`, or keep it as `HORSE_RACING_API_KEY` in your `.Renviron` file.
3. Ask for something:

```r
library(apihorseracing)

yesterday <- racing_results_yesterday()
data.frame(course = yesterday$course, races = sapply(yesterday$races, nrow))
```

Lists come back as data frames. What the API nests is laid flat, and a list within a row, such as the races of a meeting, is a data frame of its own. A single record comes back as a named list:

```r
race <- racing_race("rc_3158DA0")
race$course                          # "Wolverhampton"
race$runners[, c("position", "horse", "jockey", "trainer", "weight")]
meta(race)                           # what the API said beside the answer
```

Every function has its own help page, such as `?racing_draw_bias`. What a call must have goes first, and everything else is an argument with the API's own name. Dates can be text or a `Date`.

There are more ready-to-run scripts in [`examples/`](examples).

## What the free key opens

18 of the 72 endpoints here, marked **Free** in [the table below](#every-endpoint), at 60 calls a minute and 50 a day. It reads yesterday's racing in every country, without prices.

A call your plan does not reach is an error of the class `racing_upgrade_required`, and says which plan opens it.

## Recipes

### Every race of a day in one table

```r
meetings <- racing_results_yesterday()
columns <- c("race_id", "course", "time", "name", "distance", "going", "runners")
races <- do.call(rbind, lapply(meetings$races, function(r) r[, columns]))
head(races)
```

### A horse's form

```r
found <- racing_horses_search("provencal")
found[, c("horse_id", "name", "career.runs", "career.wins")]

form <- racing_horse_form("hs_14RMTTR", max = Inf)
form[, c("date", "course", "distance", "going", "position", "runners")]

racing_horse_pedigree("hs_14RMTTR")$pedigree$sire$name
```

### Draw bias

```r
# Do low, middle or high stalls win more at Wolverhampton, over seven furlongs?
draw <- racing_draw_bias("cr_D1XAJ2", distance = "7f 36y")
draw$by_third[, c("section", "runs", "first", "win_pct", "a_e")]
draw$by_stall[, c("draw", "runs", "win_pct")]
```

### Standard times

```r
# The median winning time for each distance at Wolverhampton
times <- racing_standard_times("cr_D1XAJ2")$times
times[, c("distance", "races", "standard_seconds")]
```

### Trainers and jockeys

```r
# Where does this trainer win most, and with whom?
courses <- racing_trainer_courses("tr_E25224", min_runs = 20)$course
courses[, c("course", "runs", "first", "win_pct")]

riders <- racing_trainer_jockeys("tr_E25224", months = 24, min_runs = 20)$jockey
riders[, c("jockey", "runs", "first", "win_pct")]
```

`win_pct` is a share: 0.25 is one in four. `a_e` is the number of winners beside the number expected, so 1 is as expected.

### Ask your own question

```r
# Do horses run worse after a long break, over jumps in Britain?
breaks <- racing_layoff(region = "GB", run_type = "Hurdle", months = 60)$layoff
breaks[, c("layoff", "runs", "win_pct", "a_e")]

# How much does the size of the field matter?
fields <- racing_breakdown(by = "field_size", region = "GB")$field_size
fields[, c("field_size", "runs", "win_pct")]
```

### Find races

```r
races <- racing_races(region = "GB", run_type = "Chase", min_distance = "3m",
                      date_from = "2026-01-01", date_to = "2026-03-31", max = 100)
races[, c("date", "course", "name", "distance", "going", "runners")]
```

### Who runs next

```r
ahead <- racing_racecards_upcoming(trainer_id = "tr_E25224")
if (nrow(ahead)) head(ahead)

changes <- racing_racecard_changes(change_type = "non_runner")
if (nrow(changes)) changes[, c("changed_at", "course", "time", "horse")]
```

When nothing matches, you get an empty data frame. Check `nrow()` before you pick columns.

## Every endpoint

Each endpoint links to its own page in the documentation, with every parameter. **Paid** is any paid plan, and **Live** a plan with the cards of today and the days ahead. The Analyst plan opens everything.

### Results

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_results_yesterday()` | [`GET /v1/results/yesterday`](https://apihorseracing.com/documentation/results-yesterday) | Every race run yesterday, at each course's own day, grouped into meetings | Free |
| `racing_results_latest()` | [`GET /v1/results/latest`](https://apihorseracing.com/documentation/results-latest) | The races settled most recently, newest first | Free |
| `racing_results()` | [`GET /v1/results/{date}`](https://apihorseracing.com/documentation/results) | The races run on a day, grouped into meetings | Free |
| `racing_races()` | [`GET /v1/races/search`](https://apihorseracing.com/documentation/races-search) | Races by date, country, course, type, going, class, distance or field size | Paid |
| `racing_race()` | [`GET /v1/races/{race_id}`](https://apihorseracing.com/documentation/races) | One race in full: the conditions and every runner with its position, jockey, trainer and weight | Free |
| `racing_race_runners()` | [`GET /v1/races/{race_id}/runners`](https://apihorseracing.com/documentation/races-runners) | Only the runners of one race | Free |
| `racing_race_result()` | [`GET /v1/races/{race_id}/result`](https://apihorseracing.com/documentation/races-result) | The finishing order of one race, with those that did not finish, times, weather and prize money | Free |
| `racing_race_analysis()` | [`GET /v1/races/{race_id}/analysis`](https://apihorseracing.com/documentation/races-analysis) | One race in context: what its course and distance usually produce | Paid |
| `racing_upsets()` | [`GET /v1/upsets`](https://apihorseracing.com/documentation/upsets) | The biggest shocks of a day, or of up to 7 days, with a score from 0 to 100 and the reasons in plain words | Free |
| `racing_upset()` | [`GET /v1/upsets/{race_id}`](https://apihorseracing.com/documentation/upsets-race) | Whether one race was an upset, and why | Free |
| `racing_reports()` | [`GET /v1/reports`](https://apihorseracing.com/documentation/reports-search) | Written race reports, newest first | Complete |
| `racing_report()` | [`GET /v1/reports/{race_id}`](https://apihorseracing.com/documentation/reports-race) | The written report of one race, with a line for every runner | Complete |

### Racecards and meetings

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_racecards_today()` | [`GET /v1/racecards/today`](https://apihorseracing.com/documentation/racecards-today) | Every meeting and race of today, grouped by course | Live |
| `racing_racecards_upcoming()` | [`GET /v1/racecards/upcoming`](https://apihorseracing.com/documentation/racecards-upcoming) | Races of the next few days | Live |
| `racing_racecards()` | [`GET /v1/racecards/{date}`](https://apihorseracing.com/documentation/racecards) | The full card of a day, grouped into meetings | Free |
| `racing_racecard_changes()` | [`GET /v1/racecards/changes`](https://apihorseracing.com/documentation/racecards-changes) | Every non-runner and change to a card before the start, with the time it was seen | Paid |
| `racing_meetings()` | [`GET /v1/meetings/{date}`](https://apihorseracing.com/documentation/meetings) | One row for each course racing on a day, with its going and number of races | Free |
| `racing_meeting()` | [`GET /v1/meetings/{meeting_id}`](https://apihorseracing.com/documentation/meetings-meeting) | One meeting and every race on it | Free |
| `racing_calendar()` | [`GET /v1/meetings/calendar`](https://apihorseracing.com/documentation/meetings-calendar) | The fixture list: 30 days back and the week ahead, one row for each course and day | Paid |

### Horses

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_horses_search()` | [`GET /v1/horses/search`](https://apihorseracing.com/documentation/horses-search) | Horses by name, with their career totals | Paid |
| `racing_horse()` | [`GET /v1/horses/{horse_id}`](https://apihorseracing.com/documentation/horses) | A horse's career record and pedigree | Paid |
| `racing_horse_form()` | [`GET /v1/horses/{horse_id}/form`](https://apihorseracing.com/documentation/horses-form) | A horse's runs, newest first | Paid |
| `racing_horse_pedigree()` | [`GET /v1/horses/{horse_id}/pedigree`](https://apihorseracing.com/documentation/horses-pedigree) | A horse's sire, dam and dam's sire, and others by the same sire | Paid |
| `racing_horses_compare()` | [`GET /v1/horses/compare`](https://apihorseracing.com/documentation/horses-compare) | Every race two to six horses have run in together, and who finished ahead | Paid |
| `racing_horse_stats()` | [`GET /v1/horses/{horse_id}/stats`](https://apihorseracing.com/documentation/horses-stats) | A horse's record, whole or split by course, going, distance, jockey and more | Analyst |
| `racing_horse_trend()` | [`GET /v1/horses/{horse_id}/trend`](https://apihorseracing.com/documentation/horses-trend) | Each run measured against what was expected of the horse, with a rolling average | Analyst |
| `racing_horse_layoff()` | [`GET /v1/horses/{horse_id}/layoff`](https://apihorseracing.com/documentation/horses-layoff) | How a horse runs by the days since its last run | Analyst |

### Trainers, jockeys and owners

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_trainers_search()` | [`GET /v1/trainers/search`](https://apihorseracing.com/documentation/trainers-search) | Trainers by name | Paid |
| `racing_trainer()` | [`GET /v1/trainers/{trainer_id}`](https://apihorseracing.com/documentation/trainers) | A trainer's runs, wins and number of horses | Paid |
| `racing_trainer_form()` | [`GET /v1/trainers/{trainer_id}/form`](https://apihorseracing.com/documentation/trainers-form) | A trainer's runners, newest first | Paid |
| `racing_trainer_stats()` | [`GET /v1/trainers/{trainer_id}/stats`](https://apihorseracing.com/documentation/trainers-stats) | A trainer's record, whole or split by course, going, distance, jockey and more | Analyst |
| `racing_trainer_courses()` | [`GET /v1/trainers/{trainer_id}/courses`](https://apihorseracing.com/documentation/trainers-courses) | A trainer's record at each course | Analyst |
| `racing_trainer_jockeys()` | [`GET /v1/trainers/{trainer_id}/jockeys`](https://apihorseracing.com/documentation/trainers-jockeys) | A trainer's record with each jockey | Analyst |
| `racing_trainer_owners()` | [`GET /v1/trainers/{trainer_id}/owners`](https://apihorseracing.com/documentation/trainers-owners) | A trainer's record for each owner | Analyst |
| `racing_jockeys_search()` | [`GET /v1/jockeys/search`](https://apihorseracing.com/documentation/jockeys-search) | Jockeys by name | Paid |
| `racing_jockey()` | [`GET /v1/jockeys/{jockey_id}`](https://apihorseracing.com/documentation/jockeys) | A jockey's rides, wins and number of horses | Paid |
| `racing_jockey_form()` | [`GET /v1/jockeys/{jockey_id}/form`](https://apihorseracing.com/documentation/jockeys-form) | A jockey's rides, newest first | Paid |
| `racing_jockey_stats()` | [`GET /v1/jockeys/{jockey_id}/stats`](https://apihorseracing.com/documentation/jockeys-stats) | A jockey's record, whole or split by course, going, distance, trainer and more | Analyst |
| `racing_jockey_trainers()` | [`GET /v1/jockeys/{jockey_id}/trainers`](https://apihorseracing.com/documentation/jockeys-trainers) | A jockey's record for each trainer | Analyst |
| `racing_owners_search()` | [`GET /v1/owners/search`](https://apihorseracing.com/documentation/owners-search) | Owners by name | Paid |
| `racing_owner()` | [`GET /v1/owners/{owner_id}`](https://apihorseracing.com/documentation/owners) | An owner's runs, wins and horses | Paid |
| `racing_owner_form()` | [`GET /v1/owners/{owner_id}/form`](https://apihorseracing.com/documentation/owners-form) | An owner's runs, newest first, with the horse, trainer and jockey | Paid |
| `racing_owner_aliases()` | [`GET /v1/owners/{owner_id}/aliases`](https://apihorseracing.com/documentation/owners-aliases) | Every name an owner has raced under, with its first and last day and number of runs | Paid |
| `racing_owner_stats()` | [`GET /v1/owners/{owner_id}/stats`](https://apihorseracing.com/documentation/owners-stats) | An owner's record, whole or split by course, going, distance and more | Analyst |
| `racing_owner_courses()` | [`GET /v1/owners/{owner_id}/courses`](https://apihorseracing.com/documentation/owners-courses) | An owner's record at each course | Analyst |
| `racing_owner_jockeys()` | [`GET /v1/owners/{owner_id}/jockeys`](https://apihorseracing.com/documentation/owners-jockeys) | An owner's record with each jockey | Analyst |

### Courses

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_courses()` | [`GET /v1/courses`](https://apihorseracing.com/documentation/courses) | Every course, with its first and last meeting and number of races | Free |
| `racing_course()` | [`GET /v1/courses/{course_id}`](https://apihorseracing.com/documentation/courses-course) | One course: the types of race, surfaces and distances run there | Free |
| `racing_draw_bias()` | [`GET /v1/courses/{course_id}/draw-bias`](https://apihorseracing.com/documentation/courses-draw-bias) | How low, middle and high stalls do at a course, for each distance | Analyst |
| `racing_standard_times()` | [`GET /v1/courses/{course_id}/standard-times`](https://apihorseracing.com/documentation/courses-standard-times) | The median winning time at a course, for each distance | Analyst |
| `racing_course_going()` | [`GET /v1/courses/{course_id}/going-record`](https://apihorseracing.com/documentation/courses-going-record) | How the ground changes what wins at a course | Analyst |
| `racing_course_casualties()` | [`GET /v1/courses/{course_id}/casualties`](https://apihorseracing.com/documentation/courses-casualties) | How often horses fail to finish at a course, by type of race | Analyst |
| `racing_course_stats()` | [`GET /v1/courses/{course_id}/stats`](https://apihorseracing.com/documentation/courses-stats) | The record of everything run at a course, whole or split by distance, going, draw, trainer and more | Analyst |
| `racing_course_favourites()` | [`GET /v1/courses/{course_id}/favourites`](https://apihorseracing.com/documentation/courses-favourites) | How often the favourite wins at a course, by type of race, going, distance and more | Analyst |

### Analysis across every race

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_breakdown()` | [`GET /v1/analysis/breakdown`](https://apihorseracing.com/documentation/analysis-breakdown) | The whole archive, split by country, going, surface, field size, days off, year and more | Analyst |
| `racing_angles()` | [`GET /v1/analysis/angles`](https://apihorseracing.com/documentation/analysis-angles) | Any mix of filters, whole or split by one thing: age, draw, headgear, sire, trainer, distance and many more | Analyst |
| `racing_layoff()` | [`GET /v1/analysis/layoff`](https://apihorseracing.com/documentation/analysis-layoff) | How horses run by the days since their last run, across every race | Analyst |
| `racing_precedents()` | [`GET /v1/analysis/precedents`](https://apihorseracing.com/documentation/analysis-precedents) | Races run under the same conditions as one you name | Analyst |
| `racing_race_runner_stats()` | [`GET /v1/races/{race_id}/runner-stats`](https://apihorseracing.com/documentation/races-runner-stats) | For every runner of a race: how its trainer does overall, lately, at the course and with the jockey, and how its draw does | Analyst |

### Search and coverage

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_search()` | [`GET /v1/search`](https://apihorseracing.com/documentation/search) | Horses, trainers, jockeys and courses by name, in one call | Paid |
| `racing_countries()` | [`GET /v1/countries`](https://apihorseracing.com/documentation/countries) | Every country, with its number of races and what they carry | Free |
| `racing_reference()` | [`GET /v1/reference`](https://apihorseracing.com/documentation/reference) | The values that filters take: goings, classes, surfaces and types of race | Free |
| `racing_coverage()` | [`GET /v1/meta/coverage`](https://apihorseracing.com/documentation/meta-coverage) | How many races, runners and horses are held, and what your plan reads | Free |
| `racing_catalogue()` | [`GET /v1/meta/catalogue`](https://apihorseracing.com/documentation/meta-catalogue) | Every country year by year: its races, and the share of them that carry each field | Free |
| `racing_corrections()` | [`GET /v1/meta/corrections`](https://apihorseracing.com/documentation/meta-corrections) | Past days whose races were added, changed or removed, so you can read them again | Paid |
| `racing_report_coverage()` | [`GET /v1/meta/reports`](https://apihorseracing.com/documentation/meta-reports) | How many written reports there are, by country and year | Paid |

### Prices

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_race_market()` | [`GET /v1/races/{race_id}/market`](https://apihorseracing.com/documentation/races-market) | The starting price of every runner in a race, and how it moved before the start | Paid |
| `racing_race_dividends()` | [`GET /v1/races/{race_id}/dividends`](https://apihorseracing.com/documentation/races-dividends) | The dividends and prize money of a race, where they were published | Paid |
| `racing_price_performance()` | [`GET /v1/market/sp-performance`](https://apihorseracing.com/documentation/market-sp-performance) | How often runners at each starting price won, beside what the price said | Analyst |
| `racing_market_movers()` | [`GET /v1/market/movers`](https://apihorseracing.com/documentation/market-movers) | Whether runners whose price moved did better or worse than others | Analyst |
| `racing_market_overround()` | [`GET /v1/market/overround`](https://apihorseracing.com/documentation/market-overround) | The book percentage by field size, course, country or year | Analyst |

### Your key

| Function | Endpoint | What it gives | Plan |
|---|---|---|---|
| `racing_usage()` | [`GET /v1/account/usage`](https://apihorseracing.com/documentation/account-usage) | Your calls and errors, day by day and by endpoint | Free |

## Paging

Long lists come a page at a time, up to 50 rows each. `max` says how many rows you want in all, and the pages are read and joined for you:

```r
racing_horse_form("hs_14RMTTR", limit = 10)      # the last 10 runs
racing_horse_form("hs_14RMTTR", max = 100)       # up to 100, over as many pages as it takes
racing_horse_form("hs_14RMTTR", max = Inf)       # every run
```

Each page is one call.

## Errors

Every error has the class `racing_error`, and one more that says what went wrong, so `tryCatch` can tell them apart. Those the API sends also carry `status`, `code` and `docs`, a link that explains it.

| Class | When |
|---|---|
| `racing_unauthorized` | No key, or one the API does not know |
| `racing_upgrade_required` | The endpoint or the day is outside your plan. `plan_needed` names the plan that opens an endpoint |
| `racing_not_found` | No such race, horse, trainer, jockey, owner or course |
| `racing_invalid` | A parameter or an id is missing or malformed; the message names it |
| `racing_rate_limited` | Too many calls this minute, and the retries ran out |
| `racing_quota_exceeded` | The calls your plan includes are spent |
| `racing_server_error` | Something went wrong on the API's side |
| `racing_no_answer` | No answer came back |

```r
race <- tryCatch(
  racing_race("rc_3158DA0"),
  racing_not_found = function(e) "no such race",
  racing_upgrade_required = function(e) conditionMessage(e)
)
```

The API's own list is on the [errors page](https://apihorseracing.com/documentation/errors).

## Limits and retries

- Over the minute's limit, the client waits as long as the API asks, then tries again.
- Server errors and lost connections are tried twice more, with a growing wait.
- A spent quota, a bad request or a missing plan is an error at once.
- `racing_limits()` holds what the last answer said of your limits, and `racing_usage()` counts your calls by day and by endpoint.

The limits for each plan are on the [plans page](https://apihorseracing.com/pricing).

## Settings

```r
options(
  racing.timeout = 30,            # seconds for one call
  racing.max_retries = 2,
  racing.max_retry_delay = 60     # a longer wait is an error instead
)
```

Any path can also be asked for directly: `racing_get("/v1/horses/{horse_id}/form", list(horse_id = "hs_14RMTTR"))`.

## Questions

**Is there a free horse racing API?** Yes. A [free key](https://apihorseracing.com) reads yesterday's results, runners and meetings in every country, with no card.

**Does it cover flat racing and jumps?** Both. `run_type` is `Flat`, `Hurdle`, `Chase` or `NH Flat`, and `racing_reference()` lists every value.

**How far back do results go?** To January 2017 in full. A paid plan with the archive also holds some older races.

**Are the runner statistics safe for testing an idea on old races?** `racing_race_runner_stats()` counts only racing before the day of the race. Other statistics cover the dates you give them, so end those before the race you test.

**Can I use it with the tidyverse?** Yes. Lists are ordinary data frames, so they go straight into dplyr and ggplot2.

**Is there a version for another language?** Yes: [Python, JavaScript, PHP and Go](https://github.com/APIHorseRacing/horse-racing-api-sdk).

**Something is wrong or missing.** For the data or your account, use the [support page](https://apihorseracing.com/support). For this client, open an [issue](https://github.com/APIHorseRacing/r-sdk/issues).

## Licence

The code is MIT licensed, see [LICENSE](LICENSE). The data is under the [API's terms](https://apihorseracing.com/terms).
