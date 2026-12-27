\name{racing_meeting}
\alias{racing_meeting}
\title{One meeting and every race on it}
\description{
One meeting and every race on it.
}
\usage{
racing_meeting(meeting_id)
}
\arguments{
  \item{meeting_id}{a meeting id, such as \code{mt_2Q6KN84}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/meetings/\{meeting_id\}}. Documentation: \url{https://apihorseracing.com/documentation/meetings-meeting}
}
