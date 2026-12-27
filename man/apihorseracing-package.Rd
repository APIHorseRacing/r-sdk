\name{apihorseracing-package}
\alias{apihorseracing-package}
\alias{apihorseracing}
\docType{package}
\title{The Horse Racing API from R}
\description{
One function for each call of the Horse Racing API. Lists come back as data frames, ready to study.
}
\details{
Get a free key at \url{https://apihorseracing.com}, then use \code{\link{racing_key}} or set \code{HORSE_RACING_API_KEY} in your \code{.Renviron} file.
The documentation shows the fields of each answer: \url{https://apihorseracing.com/documentation}
}
\examples{
\dontrun{
racing_key("your key")
racing_results_yesterday(region = "GB")
}
}
\keyword{package}
