\name{racing_course}
\alias{racing_course}
\title{One course}
\description{
One course: the types of race, surfaces and distances run there.
}
\usage{
racing_course(course_id)
}
\arguments{
  \item{course_id}{a course id, such as \code{cr_D1XAJ2}.}
}
\value{
A data frame with one row for each result, or a named list where the answer is a single record. \code{\link{meta}} gives what the API said beside it.
}
\details{
A free key opens this call, for yesterday's racing.

Endpoint: \code{GET /v1/courses/\{course_id\}}. Documentation: \url{https://apihorseracing.com/documentation/courses-course}
}
