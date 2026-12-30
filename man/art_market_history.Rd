\name{art_market_history}
\alias{art_market_history}
\title{Recent Mid-Market Rates}
\description{
Reads recent mid-market rates for one pair. It needs an API key.
}
\usage{
art_market_history(source, target, period = c("30d", "1d", "7d", "1y"),
  key = Sys.getenv("ALLRATESTODAY_API_KEY"))
}
\arguments{
\item{source, target}{Three-letter currency codes, such as \code{"USD"}.}
\item{period}{The time window. \code{"1d"} gives hourly points, \code{"7d"} and \code{"30d"} daily points, and \code{"1y"} weekly points.}
\item{key}{Your API key. By default it is read from the \env{ALLRATESTODAY_API_KEY} environment variable.}
}
\value{
A data frame with the columns \code{time} (UTC) and \code{rate}.
}
\examples{
if (interactive()) {
  art_market_history("USD", "EUR", "7d")
}
}
