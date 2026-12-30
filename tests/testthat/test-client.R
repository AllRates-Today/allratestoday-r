fake <- function(body, status = 200L) {
  seen <- new.env()
  seen$fn <- function(url, headers) {
    seen$url <- url
    seen$headers <- headers
    list(status = status, body = body)
  }
  seen
}

test_that("art_rate reads the open table without a key and the keyed one with it", {
  f <- fake('{"rate_date":"2026-12-30","rate":0.94,"rate_type":"reference","derived":true}')
  local_mocked_bindings(art_http = f$fn)
  r <- art_rate("usd", "eur", key = "")
  expect_equal(f$url, "https://allratestoday.com/api/open/central-bank/ecb?source=USD&target=EUR")
  expect_false("Authorization" %in% names(f$headers))
  expect_equal(r$rate, 0.94)
  expect_equal(r$date, as.Date("2026-12-30"))
  expect_true(r$derived)
  art_rate("USD", "EUR", bank = "boe", key = "k")
  expect_match(f$url, "/api/v1/central-bank/boe/latest?source=USD", fixed = TRUE)
  expect_equal(f$headers[["Authorization"]], "Bearer k")
  art_rate("USD", "EUR", date = as.Date("2026-06-28"), key = "k")
  expect_match(f$url, "/ecb/2026-06-28?", fixed = TRUE)
})

test_that("art_table returns one row per rate", {
  f <- fake('{"rate_date":"2026-12-30","rates":[{"base":"EUR","quote":"USD","type":"reference","value":1.05},{"base":"EUR","quote":"GBP","type":"reference","value":0.86}]}')
  local_mocked_bindings(art_http = f$fn)
  t <- art_table(key = "")
  expect_equal(nrow(t), 2)
  expect_named(t, c("bank", "date", "base", "quote", "type", "rate"))
  local_mocked_bindings(art_http = fake('{"rate_date":"2026-12-30","rates":[]}')$fn)
  expect_equal(nrow(art_table(key = "")), 0)
})

test_that("art_history reads the series and warns when it is cut", {
  f <- fake('{"truncated":true,"rates":[{"date":"2026-12-29","rate":1.06},{"date":"2026-12-30","rate":1.05}]}')
  local_mocked_bindings(art_http = f$fn)
  expect_warning(h <- art_history("ecb", "EUR", "USD", from = "2026-12-01", key = "k"), "row limit")
  expect_equal(h$rate, c(1.06, 1.05))
  expect_match(f$url, "from=2026-12-01")
  expect_no_match(f$url, "to=2026")
})

test_that("market functions parse their replies", {
  local_mocked_bindings(art_http = fake('{"rate":0.92,"source":"mid-market"}')$fn)
  expect_equal(art_market_rate("USD", "EUR", key = "k"), 0.92)
  local_mocked_bindings(art_http = fake('{"data":[{"date":"2026-08-10","rate":302.4,"timestamp":1786320000000}]}')$fn)
  m <- art_market_history("USD", "LKR", "7d", key = "k")
  expect_equal(format(m$time, "%Y-%m-%d"), "2026-08-10")
})

test_that("bad input and missing keys stop before any request", {
  local_mocked_bindings(art_http = function(...) stop("request made"))
  expect_error(art_rate("US", "EUR"), "three-letter")
  expect_error(art_table("../x"), "source code")
  expect_error(art_table("ecb", date = "soon", key = "k"), "one date")
  expect_error(art_market_rate("USD", "EUR", key = ""), "API key")
  expect_error(art_history("ecb", "USD", "EUR", key = ""), "API key")
})

test_that("API errors are clear", {
  local_mocked_bindings(art_http = fake("{}", 401L)$fn)
  expect_error(art_table("hmrc", key = ""), "401.*key")
  local_mocked_bindings(art_http = fake("", NA_integer_)$fn)
  expect_error(art_symbols(), "Could not reach")
  local_mocked_bindings(art_http = fake("<html>")$fn)
  expect_error(art_symbols(), "not valid JSON")
})
