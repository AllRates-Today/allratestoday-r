\name{art_market_rate}
\alias{art_market_rate}
\title{Current Mid-Market Rate}
\description{
Reads the current mid-market rate for one pair. It needs an API key.
}
\usage{
art_market_rate(source, target,
  key = Sys.getenv("ALLRATESTODAY_API_KEY"))
}
\arguments{
\item{source, target}{Three-letter currency codes, such as \code{"USD"}.}
\item{key}{Your API key. By default it is read from the \env{ALLRATESTODAY_API_KEY} environment variable.}
}
\value{
A number: how many units of \code{target} one unit of \code{source} is worth.
}
\examples{
if (interactive()) {
  art_market_rate("USD", "EUR")
}
}
