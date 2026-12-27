\name{racing_calendar}
\alias{racing_calendar}
\title{The fixture list}
\description{
The fixture list: 30 days back and the week ahead, one row for each course and day.
}
\usage{
racing_calendar(date_from = NULL, date_to = NULL, country = NULL, course_id = NULL)
}
\arguments{
  \item{date_from}{the first day, up to 60 days back. 30 days ago when left out.}
  \item{date_to}{the last day. The last day with cards, about a week ahead, when left out.}
  \item{country}{one country code or several, such as GB,IRE. \code{racing_countries()} lists the codes.}
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
This call needs a paid plan: \url{https://apihorseracing.com/pricing}

Endpoint: \code{GET /v1/meetings/calendar}. Documentation: \url{https://apihorseracing.com/documentation/meetings-calendar}
}
