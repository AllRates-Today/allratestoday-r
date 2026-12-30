art_market_rate <- function(source, target, key = Sys.getenv("ALLRATESTODAY_API_KEY")) {
  source <- art_check_ccy(source, "source")
  target <- art_check_ccy(target, "target")
  art_need_key(key)
  res <- art_get("/api/rate", list(source = source, target = target), key)
  if (!is.numeric(res$rate)) stop("No rate was returned for this pair.", call. = FALSE)
  res$rate
}

art_market_history <- function(source, target, period = c("30d", "1d", "7d", "1y"),
                               key = Sys.getenv("ALLRATESTODAY_API_KEY")) {
  source <- art_check_ccy(source, "source")
  target <- art_check_ccy(target, "target")
  period <- match.arg(period)
  art_need_key(key)
  res <- art_get("/api/historical-rates",
                 list(source = source, target = target, period = period), key)
  d <- art_frame(res$data)
  if (!nrow(d)) {
    return(data.frame(time = as.POSIXct(character(), tz = "UTC"), rate = numeric()))
  }
  data.frame(time = as.POSIXct(d$timestamp / 1000, origin = "1970-01-01", tz = "UTC"),
             rate = as.numeric(d$rate))
}
