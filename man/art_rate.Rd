\name{art_rate}
\alias{art_rate}
\title{Official Rate for One Currency Pair}
\description{
Reads one pair from the official table of a central bank, tax office or customs authority.
}
\usage{
art_rate(source, target, bank = "ecb", date = NULL,
  key = Sys.getenv("ALLRATESTODAY_API_KEY"))
}
\arguments{
\item{source, target}{Three-letter currency codes, such as \code{"USD"}.}
\item{bank}{A source code, such as \code{"ecb"} or \code{"boe"}. See \code{\link{art_sources}}.}
\item{date}{A date. Leave it \code{NULL} for the latest table. On weekends and holidays the most recent earlier table is returned.}
\item{key}{Your API key. By default it is read from the \env{ALLRATESTODAY_API_KEY} environment variable.}
}
\details{
Latest tables of some sources can be read without a key; other sources, and all dated tables, need one. Dated tables are part of paid plans.
}
\value{
A data frame with one row and the columns \code{bank}, \code{date} (the date the institution gave to the rate), \code{source}, \code{target}, \code{rate}, \code{type} and \code{derived}. \code{derived} is \code{TRUE} when the pair was computed from other rates in the same table.
}
\examples{
if (interactive()) {
  art_rate("USD", "EUR")
}
}
