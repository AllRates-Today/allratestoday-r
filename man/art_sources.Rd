\name{art_sources}
\alias{art_sources}
\title{List of Official Sources}
\description{
Lists the central banks, tax offices and customs authorities that the API covers.
}
\usage{
art_sources()
}
\value{
A data frame with the columns \code{code}, \code{name}, \code{latest} (date of the newest table), \code{cadence} and \code{stale}.
}
\examples{
if (interactive()) {
  head(art_sources())
}
}
