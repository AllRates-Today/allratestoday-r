art_bank_path <- function(bank, key) {
  if (nzchar(key)) paste0("/api/v1/central-bank/", bank, "/latest")
  else paste0("/api/open/central-bank/", bank)
}

art_table <- function(bank = "ecb", date = NULL, key = Sys.getenv("ALLRATESTODAY_API_KEY")) {
  bank <- art_check_bank(bank)
  date <- art_check_date(date, "date")
  if (is.null(date)) {
    res <- art_get(art_bank_path(bank, key), key = key)
  } else {
    art_need_key(key)
    res <- art_get(paste0("/api/v1/central-bank/", bank, "/", date), key = key)
  }
  rates <- art_frame(res$rates)
  if (!nrow(rates)) {
    return(data.frame(bank = character(), date = as.Date(character()), base = character(),
                      quote = character(), type = character(), rate = numeric()))
  }
  data.frame(bank = bank, date = as.Date(res$rate_date), base = rates$base, quote = rates$quote,
             type = rates$type, rate = as.numeric(rates$value), stringsAsFactors = FALSE)
}

art_rate <- function(source, target, bank = "ecb", date = NULL,
                     key = Sys.getenv("ALLRATESTODAY_API_KEY")) {
  source <- art_check_ccy(source, "source")
  target <- art_check_ccy(target, "target")
  bank <- art_check_bank(bank)
  date <- art_check_date(date, "date")
  query <- list(source = source, target = target)
  if (is.null(date)) {
    res <- art_get(art_bank_path(bank, key), query, key)
  } else {
    art_need_key(key)
    res <- art_get(paste0("/api/v1/central-bank/", bank, "/", date), query, key)
  }
  if (!is.numeric(res$rate)) stop("No rate was returned for this pair.", call. = FALSE)
  data.frame(bank = bank, date = as.Date(res$rate_date), source = source, target = target,
             rate = res$rate,
             type = if (is.null(res$rate_type)) NA_character_ else res$rate_type,
             derived = isTRUE(res$derived), stringsAsFactors = FALSE)
}

art_history <- function(bank, source, target, from = NULL, to = NULL,
                        key = Sys.getenv("ALLRATESTODAY_API_KEY")) {
  bank <- art_check_bank(bank)
  source <- art_check_ccy(source, "source")
  target <- art_check_ccy(target, "target")
  from <- art_check_date(from, "from")
  to <- art_check_date(to, "to")
  art_need_key(key)
  res <- art_get(paste0("/api/v1/central-bank/", bank, "/history"),
                 list(source = source, target = target, from = from, to = to), key)
  if (isTRUE(res$truncated)) {
    warning("The reply was cut at the row limit. Ask for a shorter date range.", call. = FALSE)
  }
  rates <- art_frame(res$rates)
  if (!nrow(rates)) {
    return(data.frame(bank = character(), date = as.Date(character()), source = character(),
                      target = character(), rate = numeric()))
  }
  dates <- if (is.null(rates$date)) rates$rate_date else rates$date
  values <- if (is.null(rates$rate)) rates$value else rates$rate
  data.frame(bank = bank, date = as.Date(dates), source = source, target = target,
             rate = as.numeric(values), stringsAsFactors = FALSE)
}

art_sources <- function() {
  s <- art_frame(art_get("/api/open/central-banks")$sources)
  keep <- intersect(c("code", "name", "latest", "cadence", "stale"), names(s))
  s <- s[, keep, drop = FALSE]
  if (!is.null(s$latest)) s$latest <- as.Date(s$latest)
  s
}

art_symbols <- function() {
  art_frame(art_get("/api/v1/symbols")$currencies)
}
