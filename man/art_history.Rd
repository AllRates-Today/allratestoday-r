\name{art_history}
\alias{art_history}
\title{History of an Official Rate}
\description{
Reads a time series of one pair from one institution. History is part of paid plans.
}
\usage{
art_history(bank, source, target, from = NULL, to = NULL,
  key = Sys.getenv("ALLRATESTODAY_API_KEY"))
}
\arguments{
\item{bank}{A source code, such as \code{"ecb"} or \code{"boe"}. See \code{\link{art_sources}}.}
\item{source, target}{Three-letter currency codes, such as \code{"USD"}.}
\item{from, to}{First and last date. By default, the last year.}
\item{key}{Your API key. By default it is read from the \env{ALLRATESTODAY_API_KEY} environment variable.}
}
\value{
A data frame with one row per date and the columns \code{bank}, \code{date}, \code{source}, \code{target} and \code{rate}. A warning is given when the range was too long and rows were left out.
}
\examples{
if (interactive()) {
  art_history("ecb", "EUR", "USD", from = "2026-01-01")
}
}
