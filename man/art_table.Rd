\name{art_table}
\alias{art_table}
\title{Official Rate Table of One Institution}
\description{
Reads the whole rate table of a central bank, tax office or customs authority.
}
\usage{
art_table(bank = "ecb", date = NULL,
  key = Sys.getenv("ALLRATESTODAY_API_KEY"))
}
\arguments{
\item{bank}{A source code, such as \code{"ecb"} or \code{"boe"}. See \code{\link{art_sources}}.}
\item{date}{A date. Leave it \code{NULL} for the latest table. On weekends and holidays the most recent earlier table is returned.}
\item{key}{Your API key. By default it is read from the \env{ALLRATESTODAY_API_KEY} environment variable.}
}
\details{
Latest tables of some sources can be read without a key; other sources, and all dated tables, need one. Dated tables are part of paid plans.
}
\value{
A data frame with one row per rate and the columns \code{bank}, \code{date}, \code{base}, \code{quote}, \code{type} and \code{rate}. One unit of \code{base} is worth \code{rate} units of \code{quote}.
}
\examples{
if (interactive()) {
  head(art_table("ecb"))
}
}
