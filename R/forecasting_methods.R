# forecasting_methods.R
library(forecast)

run_naive <- function(actual) {
  n <- length(actual)
  list(fitted = c(NA, actual[-n]), forecast = actual[n], name = "1. Naive")
}

run_moving_average <- function(actual, k = 12) {
  fitted <- as.numeric(stats::filter(actual, rep(1/k, k), sides = 1))
  list(fitted = fitted, forecast = mean(tail(actual, k)),
       name = paste0("2. Moving Average (k=", k, ")"))
}

run_holt <- function(ts_obj) {
  m <- holt(ts_obj, h = 1)
  list(fitted = as.numeric(m$fitted),
       forecast = as.numeric(m$mean[1]),
       name = "5. Holt Trend-Corrected ES")
}

