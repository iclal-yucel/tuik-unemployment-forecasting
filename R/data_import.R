# data_import.R
library(tuikr); library(httr); library(readxl)
library(dplyr); library(zoo); library(lubridate)

import_unemployment_data <- function() {
  labour_tables <- statistical_tables("8")
  lf_row <- labour_tables |>
    filter(node_type == "istab",
           table_name == "Main labour force indicators (15+ age)") |>
    slice(1)
  response <- GET(lf_row$table_url,
    add_headers(
      `User-Agent` = "Mozilla/5.0",
      `Accept`     = "application/vnd.ms-excel, application/octet-stream, */*",
      `Referer`    = "https://veriportali.tuik.gov.tr/"
    ))
  tmp_file <- tempfile(fileext = ".xls")
  writeBin(content(response, "raw"), tmp_file)
  raw_data <- read_excel(tmp_file, col_names = FALSE)
  raw_data[6:259, c(1, 2, 10)] |>
    rename(year = 1, month_name = 2, rate = 3) |>
    mutate(
      year = as.numeric(na.locf(year, na.rm = FALSE)),
      rate = as.numeric(rate),
      month_num = case_when(
        grepl("Oca|Jan", month_name) ~ 1,
        grepl("Sub|Feb", month_name) ~ 2,
        grepl("Mar", month_name) ~ 3,
        grepl("Nis|Apr", month_name) ~ 4,
        grepl("May", month_name) ~ 5,
        grepl("Haz|Jun", month_name) ~ 6,
        grepl("Tem|Jul", month_name) ~ 7,
        grepl("Agu|Aug", month_name) ~ 8,
        grepl("Eyl|Sep", month_name) ~ 9,
        grepl("Eki|Oct", month_name) ~ 10,
        grepl("Kas|Nov", month_name) ~ 11,
        grepl("Ara|Dec", month_name) ~ 12
      ),
      date = as.Date(paste(year, month_num, "1", sep = "-"))
    ) |>
    filter(!is.na(rate), !is.na(date)) |>
    arrange(date) |>
    select(date, rate)
}

