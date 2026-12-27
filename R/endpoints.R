# Every endpoint of the Horse Racing API, one function each.

# Results: Races already run

racing_results_yesterday <- function(region = NULL, course_id = NULL, run_type = NULL) {
  racing_get("/v1/results/yesterday", list(region = region, course_id = course_id, run_type = run_type))
}

racing_results_latest <- function(limit = NULL) {
  racing_get("/v1/results/latest", list(limit = limit))
}

racing_results <- function(date, region = NULL, course_id = NULL, run_type = NULL) {
  racing_get("/v1/results/{date}", list(date = date, region = region, course_id = course_id, run_type = run_type))
}

racing_races <- function(date_from = NULL, date_to = NULL, region = NULL, course_id = NULL, run_type = NULL, class =
                         NULL, going = NULL, surface = NULL, distance = NULL, min_distance = NULL, max_distance =
                         NULL, distance_band = NULL, handicap = NULL, min_runners = NULL, max_runners = NULL,
                         result_available = NULL, limit = NULL, cursor = NULL, max = NULL) {
  racing_get("/v1/races/search", list(date_from = date_from, date_to = date_to, region = region, course_id =
    course_id, run_type = run_type, class = class, going = going, surface = surface, distance = distance,
    min_distance = min_distance, max_distance = max_distance, distance_band = distance_band, handicap = handicap,
    min_runners = min_runners, max_runners = max_runners, result_available = result_available, limit = limit, cursor
    = cursor), max = max)
}

racing_race <- function(race_id) {
  racing_get("/v1/races/{race_id}", list(race_id = race_id))
}

racing_race_runners <- function(race_id) {
  racing_get("/v1/races/{race_id}/runners", list(race_id = race_id))
}

racing_race_result <- function(race_id) {
  racing_get("/v1/races/{race_id}/result", list(race_id = race_id))
}

racing_race_analysis <- function(race_id) {
  racing_get("/v1/races/{race_id}/analysis", list(race_id = race_id))
}

racing_upsets <- function(date = NULL, from = NULL, to = NULL, region = NULL, min_score = NULL, limit = NULL, lang =
                          NULL) {
  racing_get("/v1/upsets", list(date = date, from = from, to = to, region = region, min_score = min_score, limit =
    limit, lang = lang))
}

racing_upset <- function(race_id, lang = NULL) {
  racing_get("/v1/upsets/{race_id}", list(race_id = race_id, lang = lang))
}

racing_reports <- function(from = NULL, to = NULL, course = NULL, region = NULL, limit = NULL) {
  racing_get("/v1/reports", list(from = from, to = to, course = course, region = region, limit = limit))
}

racing_report <- function(race_id) {
  racing_get("/v1/reports/{race_id}", list(race_id = race_id))
}

# Racecards and meetings: Races to come, and the fixture list

racing_racecards_today <- function(region = NULL, course_id = NULL, run_type = NULL) {
  racing_get("/v1/racecards/today", list(region = region, course_id = course_id, run_type = run_type))
}

racing_racecards_upcoming <- function(days = NULL, horse_id = NULL, trainer_id = NULL, jockey_id = NULL, owner_id =
                                      NULL, course_id = NULL, region = NULL, run_type = NULL, cursor = NULL, max =
                                      NULL) {
  racing_get("/v1/racecards/upcoming", list(days = days, horse_id = horse_id, trainer_id = trainer_id, jockey_id =
    jockey_id, owner_id = owner_id, course_id = course_id, region = region, run_type = run_type, cursor = cursor),
    max = max)
}

racing_racecards <- function(date, region = NULL, course_id = NULL, run_type = NULL) {
  racing_get("/v1/racecards/{date}", list(date = date, region = region, course_id = course_id, run_type = run_type))
}

racing_racecard_changes <- function(since = NULL, date = NULL, race_id = NULL, region = NULL, change_type = NULL,
                                    limit = NULL, cursor = NULL, max = NULL) {
  racing_get("/v1/racecards/changes", list(since = since, date = date, race_id = race_id, region = region,
    change_type = change_type, limit = limit, cursor = cursor), max = max)
}

racing_meetings <- function(date) {
  racing_get("/v1/meetings/{date}", list(date = date))
}

racing_meeting <- function(meeting_id) {
  racing_get("/v1/meetings/{meeting_id}", list(meeting_id = meeting_id))
}

racing_calendar <- function(date_from = NULL, date_to = NULL, country = NULL, course_id = NULL) {
  racing_get("/v1/meetings/calendar", list(date_from = date_from, date_to = date_to, country = country, course_id =
    course_id))
}

# Horses: Profiles, form and pedigree

racing_horses_search <- function(q, limit = NULL, cursor = NULL, max = NULL) {
  racing_get("/v1/horses/search", list(q = q, limit = limit, cursor = cursor), max = max)
}

racing_horse <- function(horse_id) {
  racing_get("/v1/horses/{horse_id}", list(horse_id = horse_id))
}

racing_horse_form <- function(horse_id, last_n = NULL, from = NULL, to = NULL, going = NULL, distance_band = NULL,
                              course_id = NULL, limit = NULL, cursor = NULL, max = NULL) {
  racing_get("/v1/horses/{horse_id}/form", list(horse_id = horse_id, last_n = last_n, from = from, to = to, going =
    going, distance_band = distance_band, course_id = course_id, limit = limit, cursor = cursor), max = max)
}

racing_horse_pedigree <- function(horse_id) {
  racing_get("/v1/horses/{horse_id}/pedigree", list(horse_id = horse_id))
}

racing_horses_compare <- function(ids) {
  racing_get("/v1/horses/compare", list(ids = ids))
}

racing_horse_stats <- function(horse_id, by = NULL, min_runs = NULL, months = NULL) {
  racing_get("/v1/horses/{horse_id}/stats", list(horse_id = horse_id, by = by, min_runs = min_runs, months =
    months))
}

racing_horse_trend <- function(horse_id, window = NULL) {
  racing_get("/v1/horses/{horse_id}/trend", list(horse_id = horse_id, window = window))
}

racing_horse_layoff <- function(horse_id) {
  racing_get("/v1/horses/{horse_id}/layoff", list(horse_id = horse_id))
}

# Trainers, jockeys and owners: Records and runners

racing_trainers_search <- function(q, limit = NULL, cursor = NULL, max = NULL) {
  racing_get("/v1/trainers/search", list(q = q, limit = limit, cursor = cursor), max = max)
}

racing_trainer <- function(trainer_id, date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/trainers/{trainer_id}", list(trainer_id = trainer_id, date_from = date_from, date_to = date_to,
    months = months))
}

racing_trainer_form <- function(trainer_id, limit = NULL, cursor = NULL, date_from = NULL, date_to = NULL, months =
                                NULL, max = NULL) {
  racing_get("/v1/trainers/{trainer_id}/form", list(trainer_id = trainer_id, limit = limit, cursor = cursor,
    date_from = date_from, date_to = date_to, months = months), max = max)
}

racing_trainer_stats <- function(trainer_id, by = NULL, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL,
                                 date_to = NULL, months = NULL) {
  racing_get("/v1/trainers/{trainer_id}/stats", list(trainer_id = trainer_id, by = by, min_runs = min_runs, limit =
    limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_trainer_courses <- function(trainer_id, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL, date_to
                                   = NULL, months = NULL) {
  racing_get("/v1/trainers/{trainer_id}/courses", list(trainer_id = trainer_id, min_runs = min_runs, limit = limit,
    order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_trainer_jockeys <- function(trainer_id, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL, date_to
                                   = NULL, months = NULL) {
  racing_get("/v1/trainers/{trainer_id}/jockeys", list(trainer_id = trainer_id, min_runs = min_runs, limit = limit,
    order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_trainer_owners <- function(trainer_id, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL, date_to =
                                  NULL, months = NULL) {
  racing_get("/v1/trainers/{trainer_id}/owners", list(trainer_id = trainer_id, min_runs = min_runs, limit = limit,
    order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_jockeys_search <- function(q, limit = NULL, cursor = NULL, max = NULL) {
  racing_get("/v1/jockeys/search", list(q = q, limit = limit, cursor = cursor), max = max)
}

racing_jockey <- function(jockey_id, date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/jockeys/{jockey_id}", list(jockey_id = jockey_id, date_from = date_from, date_to = date_to, months
    = months))
}

racing_jockey_form <- function(jockey_id, limit = NULL, cursor = NULL, date_from = NULL, date_to = NULL, months =
                               NULL, max = NULL) {
  racing_get("/v1/jockeys/{jockey_id}/form", list(jockey_id = jockey_id, limit = limit, cursor = cursor, date_from =
    date_from, date_to = date_to, months = months), max = max)
}

racing_jockey_stats <- function(jockey_id, by = NULL, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL,
                                date_to = NULL, months = NULL) {
  racing_get("/v1/jockeys/{jockey_id}/stats", list(jockey_id = jockey_id, by = by, min_runs = min_runs, limit =
    limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_jockey_trainers <- function(jockey_id, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL, date_to =
                                   NULL, months = NULL) {
  racing_get("/v1/jockeys/{jockey_id}/trainers", list(jockey_id = jockey_id, min_runs = min_runs, limit = limit,
    order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_owners_search <- function(q, limit = NULL, cursor = NULL, max = NULL) {
  racing_get("/v1/owners/search", list(q = q, limit = limit, cursor = cursor), max = max)
}

racing_owner <- function(owner_id, names = NULL) {
  racing_get("/v1/owners/{owner_id}", list(owner_id = owner_id, names = names))
}

racing_owner_form <- function(owner_id, last_n = NULL, from = NULL, to = NULL, course_id = NULL, run_type = NULL,
                              limit = NULL, cursor = NULL, names = NULL, max = NULL) {
  racing_get("/v1/owners/{owner_id}/form", list(owner_id = owner_id, last_n = last_n, from = from, to = to,
    course_id = course_id, run_type = run_type, limit = limit, cursor = cursor, names = names), max = max)
}

racing_owner_aliases <- function(owner_id) {
  racing_get("/v1/owners/{owner_id}/aliases", list(owner_id = owner_id))
}

racing_owner_stats <- function(owner_id, names = NULL, by = NULL, min_runs = NULL, limit = NULL, order = NULL,
                               date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/owners/{owner_id}/stats", list(owner_id = owner_id, names = names, by = by, min_runs = min_runs,
    limit = limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_owner_courses <- function(owner_id, names = NULL, min_runs = NULL, limit = NULL, order = NULL, date_from =
                                 NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/owners/{owner_id}/courses", list(owner_id = owner_id, names = names, min_runs = min_runs, limit =
    limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_owner_jockeys <- function(owner_id, names = NULL, min_runs = NULL, limit = NULL, order = NULL, date_from =
                                 NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/owners/{owner_id}/jockeys", list(owner_id = owner_id, names = names, min_runs = min_runs, limit =
    limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

# Courses: What a course does to a race

racing_courses <- function(region = NULL, country = NULL) {
  racing_get("/v1/courses", list(region = region, country = country))
}

racing_course <- function(course_id) {
  racing_get("/v1/courses/{course_id}", list(course_id = course_id))
}

racing_draw_bias <- function(course_id, distance = NULL, min_runners = NULL, going = NULL, date_from = NULL, date_to =
                             NULL, months = NULL) {
  racing_get("/v1/courses/{course_id}/draw-bias", list(course_id = course_id, distance = distance, min_runners =
    min_runners, going = going, date_from = date_from, date_to = date_to, months = months))
}

racing_standard_times <- function(course_id, run_type = NULL, going = NULL, date_from = NULL, date_to = NULL, months =
                                  NULL) {
  racing_get("/v1/courses/{course_id}/standard-times", list(course_id = course_id, run_type = run_type, going =
    going, date_from = date_from, date_to = date_to, months = months))
}

racing_course_going <- function(course_id, run_type = NULL, min_runs = NULL, limit = NULL, order = NULL, date_from =
                                NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/courses/{course_id}/going-record", list(course_id = course_id, run_type = run_type, min_runs =
    min_runs, limit = limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_course_casualties <- function(course_id, run_type = NULL, going = NULL, date_from = NULL, date_to = NULL,
                                     months = NULL) {
  racing_get("/v1/courses/{course_id}/casualties", list(course_id = course_id, run_type = run_type, going = going,
    date_from = date_from, date_to = date_to, months = months))
}

racing_course_stats <- function(course_id, by = NULL, min_runs = NULL, limit = NULL, order = NULL, date_from = NULL,
                                date_to = NULL, months = NULL) {
  racing_get("/v1/courses/{course_id}/stats", list(course_id = course_id, by = by, min_runs = min_runs, limit =
    limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_course_favourites <- function(course_id, run_type = NULL, field_size = NULL, by = NULL, min_runs = NULL, limit
                                     = NULL, order = NULL, date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/courses/{course_id}/favourites", list(course_id = course_id, run_type = run_type, field_size =
    field_size, by = by, min_runs = min_runs, limit = limit, order = order, date_from = date_from, date_to =
    date_to, months = months))
}

# Analysis across every race: Questions of your own

racing_breakdown <- function(by = NULL, region = NULL, run_type = NULL, going = NULL, surface = NULL, field_size =
                             NULL, sp_band = NULL, favourite = NULL, layoff = NULL, month = NULL, min_runs = NULL,
                             limit = NULL, order = NULL, date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/analysis/breakdown", list(by = by, region = region, run_type = run_type, going = going, surface =
    surface, field_size = field_size, sp_band = sp_band, favourite = favourite, layoff = layoff, month = month,
    min_runs = min_runs, limit = limit, order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_angles <- function(by = NULL, handicap = NULL, age_band = NULL, headgear = NULL, first_time_headgear = NULL,
                          distance_band = NULL, sire = NULL, dam = NULL, damsire = NULL, region = NULL, course_id =
                          NULL, run_type = NULL, distance = NULL, going = NULL, class = NULL, field_size = NULL,
                          sp_band = NULL, draw = NULL, layoff = NULL, favourite = NULL, market_position = NULL,
                          min_price = NULL, max_price = NULL, min_runners = NULL, max_runners = NULL, min_layoff =
                          NULL, max_layoff = NULL, surface = NULL, trainer_id = NULL, jockey_id = NULL, min_runs =
                          NULL, min_expected = NULL, significant = NULL, order = NULL, limit = NULL, cursor = NULL,
                          date_from = NULL, date_to = NULL, months = NULL, max = NULL) {
  racing_get("/v1/analysis/angles", list(by = by, handicap = handicap, age_band = age_band, headgear = headgear,
    first_time_headgear = first_time_headgear, distance_band = distance_band, sire = sire, dam = dam, damsire =
    damsire, region = region, course_id = course_id, run_type = run_type, distance = distance, going = going, class
    = class, field_size = field_size, sp_band = sp_band, draw = draw, layoff = layoff, favourite = favourite,
    market_position = market_position, min_price = min_price, max_price = max_price, min_runners = min_runners,
    max_runners = max_runners, min_layoff = min_layoff, max_layoff = max_layoff, surface = surface, trainer_id =
    trainer_id, jockey_id = jockey_id, min_runs = min_runs, min_expected = min_expected, significant = significant,
    order = order, limit = limit, cursor = cursor, date_from = date_from, date_to = date_to, months = months), max =
    max)
}

racing_layoff <- function(region = NULL, run_type = NULL, min_runs = NULL, limit = NULL, order = NULL, date_from =
                          NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/analysis/layoff", list(region = region, run_type = run_type, min_runs = min_runs, limit = limit,
    order = order, date_from = date_from, date_to = date_to, months = months))
}

racing_precedents <- function(race_id = NULL, course_id = NULL, distance = NULL, going = NULL, run_type = NULL, class
                              = NULL, field_size = NULL, limit = NULL, date_from = NULL, date_to = NULL, months =
                              NULL) {
  racing_get("/v1/analysis/precedents", list(race_id = race_id, course_id = course_id, distance = distance, going =
    going, run_type = run_type, class = class, field_size = field_size, limit = limit, date_from = date_from,
    date_to = date_to, months = months))
}

racing_race_runner_stats <- function(race_id, months = NULL, recent_days = NULL, as_of = NULL) {
  racing_get("/v1/races/{race_id}/runner-stats", list(race_id = race_id, months = months, recent_days = recent_days,
    as_of = as_of))
}

# Search and coverage: What is held

racing_search <- function(q, type = NULL, limit = NULL) {
  racing_get("/v1/search", list(q = q, type = type, limit = limit))
}

racing_countries <- function() {
  racing_get("/v1/countries")
}

racing_reference <- function() {
  racing_get("/v1/reference")
}

racing_coverage <- function() {
  racing_get("/v1/meta/coverage")
}

racing_catalogue <- function(country = NULL) {
  racing_get("/v1/meta/catalogue", list(country = country))
}

racing_corrections <- function(country = NULL, changed_since = NULL, limit = NULL, cursor = NULL, since = NULL, from =
                               NULL, max = NULL) {
  racing_get("/v1/meta/corrections", list(country = country, changed_since = changed_since, limit = limit, cursor =
    cursor, since = since, from = from), max = max)
}

racing_report_coverage <- function() {
  racing_get("/v1/meta/reports")
}

# Prices: Starting prices and dividends

racing_race_market <- function(race_id) {
  racing_get("/v1/races/{race_id}/market", list(race_id = race_id))
}

racing_race_dividends <- function(race_id) {
  racing_get("/v1/races/{race_id}/dividends", list(race_id = race_id))
}

racing_price_performance <- function(region = NULL, run_type = NULL, field_size = NULL, by = NULL, min_runs = NULL,
                                     course_id = NULL, date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/market/sp-performance", list(region = region, run_type = run_type, field_size = field_size, by =
    by, min_runs = min_runs, course_id = course_id, date_from = date_from, date_to = date_to, months = months))
}

racing_market_movers <- function(direction = NULL, min_move = NULL, limit = NULL, region = NULL, run_type = NULL,
                                 date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/market/movers", list(direction = direction, min_move = min_move, limit = limit, region = region,
    run_type = run_type, date_from = date_from, date_to = date_to, months = months))
}

racing_market_overround <- function(by = NULL, region = NULL, date_from = NULL, date_to = NULL, months = NULL) {
  racing_get("/v1/market/overround", list(by = by, region = region, date_from = date_from, date_to = date_to, months
    = months))
}

# Your key: What you have used

racing_usage <- function(days = NULL) {
  racing_get("/v1/account/usage", list(days = days))
}
