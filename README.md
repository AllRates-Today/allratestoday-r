# allratestoday

R client for the [AllRatesToday](https://allratestoday.com) exchange rate API: official rates from central banks, tax offices and customs authorities, plus mid-market rates. Results come back as data frames.

## Install

```r
# install.packages("remotes")
remotes::install_github("AllRates-Today/allratestoday-r")
```

## Set your key

[Create a free API key](https://allratestoday.com/register) and store it in `.Renviron`:

```
ALLRATESTODAY_API_KEY=your_key
```

## Use

```r
library(allratestoday)

# One pair from the European Central Bank's table
art_rate("USD", "EUR")

# A whole table, from any covered institution
art_table("ecb")
art_sources()

# A daily series (paid plans)
art_history("ecb", "EUR", "USD", from = "2026-01-01")

# The current mid-market rate
art_market_rate("USD", "EUR")
```

Every official rate carries the date its institution gave to it, so a result can be cited later. `derived` is `TRUE` when a pair was computed from other rates in the same table.

The [list of institutions](https://allratestoday.com/central-bank-rates-api/institutions/) shows each source's code and currencies.

## Licence

MIT

<sub>AllRatesToday is a trading name of ALLRATESTODAY LIMITED, registered in England and Wales, company number 17660007.</sub>
