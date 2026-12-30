art_base_url <- function() {
  sub("/+$", "", getOption("allratestoday.base_url", "https://allratestoday.com"))
}

art_check_ccy <- function(x, name) {
  if (!is.character(x) || length(x) != 1L || is.na(x) || !grepl("^[A-Za-z]{3}$", x)) {
    stop("`", name, "` must be one three-letter currency code, such as \"USD\".", call. = FALSE)
  }
  toupper(x)
}

art_check_bank <- function(x) {
  if (!is.character(x) || length(x) != 1L || is.na(x) || !grepl("^[A-Za-z0-9]+$", x)) {
    stop("`bank` must be one source code, such as \"ecb\". See art_sources().", call. = FALSE)
  }
  tolower(x)
}

art_check_date <- function(x, name) {
  if (is.null(x)) return(NULL)
  d <- tryCatch(as.Date(x), error = function(e) NA)
  if (length(d) != 1L || is.na(d)) {
    stop("`", name, "` must be one date, such as \"2026-12-30\".", call. = FALSE)
  }
  format(d, "%Y-%m-%d")
}

art_url <- function(path, query = list()) {
  query <- query[!vapply(query, is.null, logical(1))]
  url <- paste0(art_base_url(), path)
  if (length(query)) {
    values <- vapply(query, function(v) URLencode(as.character(v), reserved = TRUE), character(1))
    url <- paste0(url, "?", paste0(names(query), "=", values, collapse = "&"))
  }
  url
}

art_need_key <- function(key) {
  if (!nzchar(key)) {
    stop("This call needs an API key. Get one at https://allratestoday.com/register and ",
         "pass it as `key`, or set the ALLRATESTODAY_API_KEY environment variable.",
         call. = FALSE)
  }
  invisible(key)
}

# Returns list(status, body). Kept apart so that tests can replace it.
art_http <- function(url, headers) {
  con <- url(url, open = "", headers = headers, method = "libcurl")
  on.exit(close(con), add = TRUE)
  status <- 200L
  body <- withCallingHandlers(
    tryCatch(
      {
        open(con, "rb")
        paste(readLines(con, warn = FALSE, encoding = "UTF-8"), collapse = "\n")
      },
      error = function(e) structure(list(message = conditionMessage(e)), class = "art_failure")
    ),
    warning = function(w) {
      m <- regmatches(conditionMessage(w), regexpr("HTTP status was '[0-9]{3}", conditionMessage(w)))
      if (length(m)) status <<- as.integer(sub("\\D*", "", m))
      invokeRestart("muffleWarning")
    }
  )
  if (inherits(body, "art_failure")) {
    if (status == 200L) status <- NA_integer_
    body <- body$message
  }
  list(status = status, body = body)
}

art_get <- function(path, query = list(), key = "") {
  headers <- c(
    Accept = "application/json",
    "User-Agent" = paste0("allratestoday-r/", packageVersion("allratestoday"))
  )
  if (nzchar(key)) headers <- c(headers, Authorization = paste("Bearer", key))
  res <- art_http(art_url(path, query), headers)
  if (is.na(res$status)) {
    stop("Could not reach the AllRatesToday API. Check your connection and try again.",
         call. = FALSE)
  }
  if (res$status >= 400L) {
    hint <- switch(as.character(res$status),
      "401" = "a valid API key is needed (https://allratestoday.com/register).",
      "403" = "your plan does not include this data (https://allratestoday.com/pricing).",
      "404" = "nothing was found. Check the source code, currencies and date.",
      "429" = "too many requests. Wait before you try again.",
      "the request failed. Try again later."
    )
    stop("AllRatesToday API error ", res$status, ": ", hint, call. = FALSE)
  }
  tryCatch(
    fromJSON(res$body),
    error = function(e) stop("The AllRatesToday API sent a reply that is not valid JSON.", call. = FALSE)
  )
}

art_frame <- function(x) {
  if (is.data.frame(x)) x else data.frame()
}
