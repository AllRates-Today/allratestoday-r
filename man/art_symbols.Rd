\name{art_symbols}
\alias{art_symbols}
\title{List of Currencies}
\description{
Lists the currencies that the API supports.
}
\usage{
art_symbols()
}
\value{
A data frame with the columns \code{code}, \code{name} and \code{symbol}.
}
\examples{
if (interactive()) {
  head(art_symbols())
}
}
