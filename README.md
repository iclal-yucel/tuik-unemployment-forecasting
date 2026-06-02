# Turkish Unemployment Rate Forecasting

**Student:** Iclal Yucel  
**Student Number:** 138723012  
**Course:** Forecasting Methods  
**Date:** May 2026

---

## 1. Project Overview

This project forecasts the **Turkish Unemployment Rate (%) for the 15+ age group**
using 10 classical time series forecasting methods. Data is accessed programmatically
via the tuikr R package. The target forecast period is **March 2026**.

---

## 2. Data Source and TUIK Connection

| Field | Detail |
|---|---|
| **TUIK Data Set Name** | Main labour force indicators (15+ age) |
| **TUIK Theme / Category** | Employment, Unemployment and Wages (Theme ID: 8) |
| **TUIK Table Name** | Main labour force indicators (15+ age) |
| **tuikr Dataflow ID** | NA - istab table accessed via tuikr::statistical_tables("8") table_url |
| **Selected Variable** | Unemployment Rate (%) - Total (15+ age) |
| **Data Frequency** | Monthly |
| **Time Coverage** | January 2005 - February 2026 |
| **Latest Available Observation** | February 2026 (Rate: 9.0%) |
| **Forecast Target Period** | March 2026 |
| **Date of Data Access** | 2026-05-28 |
| **R Package** | tuikr v0.2.0 |
| **Package Source** | https://github.com/emraher/tuikr |

Note: TUIK SDMX API returns HTTP 401. Data accessed via
tuikr::statistical_tables("8") + httr::GET() entirely in R.
No manual downloads. Instructor approved.

---

## 3. Research Objective

This project forecasts the Turkish Unemployment Rate (15+ age group), which
measures the percentage of the labour force that is unemployed. Forecasting
this indicator is meaningful for understanding Turkish labour market dynamics,
seasonal employment patterns, and economic conditions.

---

## 4. Use of TUIK Data in R

- Selected variable: Unemployment Rate (%) - Total (15+ age)
- Time variable: Monthly dates from January 2005
- Data frequency: Monthly (12 observations per year)
- Latest observation: February 2026 (9.0%)
- Forecast target: March 2026
- R-based adjustments: Rows 6-259 extracted, column 10 selected,
  year values filled down using zoo::na.locf(), month names converted
  to numbers. All processing in R only.

No manually prepared, edited, or externally created data was used.

---

## 5. Exploratory Time Series Analysis

- Complex trend: ~10% (2005), ~8% (2007), ~14% (2009 crisis),
  ~9% (2012-2017), ~14% (2019-2020), ~8-9% (2025-2026)
- Strong seasonality: Winter months (Jan-Mar) show higher unemployment
- Structural breaks: 2008-2009 crisis, 2018-2019 slowdown, COVID-19 (2020)
- Missing values: None (254 complete monthly observations)

---

## 6. Forecasting Methods Applied

| # | Method | Applicable |
|---|---|---|
| 1 | Naive Forecasting | Yes |
| 2 | Moving Average (k=12) | Yes |
| 3 | Weighted Moving Average | Yes |
| 4 | Simple Exponential Smoothing | Yes |
| 5 | Holt Trend-Corrected ES | Yes |
| 6 | Linear Trend Projection | Yes |
| 7 | Seasonal Indices | Yes - strong monthly seasonality |
| 8 | Additive Decomposition | Yes |
| 9 | Multiplicative Decomposition | Yes |
| 10 | Regression with Trend + Seasonal Dummies | Yes |

---

## 7. Forecast Accuracy Comparison

Seven accuracy measures: Bias/ME, MAD, MSE, MAPE, RSFE, Tracking Signal.

Full table: outputs/tables/accuracy_comparison.csv

---

## 8. Selection of the Superior Method

Selected based on lowest MAPE, tracking signal, visual fit, and structural
suitability for a series with strong seasonality and moderate trend.

See outputs/tables/final_forecast.csv for details.

---

## 9. Final Next-Period Forecast

| Field | Value |
|---|---|
| Forecast Period | March 2026 |
| Latest Observation | February 2026 (9.0%) |
| Unit | Percentage (%) |
| Full Details | See outputs/tables/final_forecast.csv |

---

## 10. Interpretation of Results

Turkish unemployment typically rises in March due to seasonal slowdowns in
agriculture and construction. The forecast reflects both the recent stabilization
trend and the expected seasonal increase in late winter.

---

## 11. Limitations

- TUIK SDMX API requires authentication; instructor-approved method used.
- Structural breaks create non-stationarity classical methods cannot fully model.
- Classical methods only (no ARIMA, no ML models).
- Point forecast only, no confidence intervals.
- Government employment programs not modelled.

---

## 12. Reproducibility

    install.packages(c("forecast","zoo","ggplot2","tidyr",
                       "lubridate","readxl","httr","rmarkdown","devtools"))
    devtools::install_github("emraher/tuikr")
    setwd("path/to/tuik-unemployment-forecasting")
    rmarkdown::render("forecasting_project.Rmd")

Or restore exact environment:

    renv::restore()
    rmarkdown::render("forecasting_project.Rmd")

Data is fetched automatically. No local data files needed.

---

## 13. Repository Structure

    tuik-unemployment-forecasting/
    ├── README.md
    ├── forecasting_project.Rmd
    ├── forecasting_project.html
    ├── renv.lock
    ├── .gitignore
    ├── outputs/
    │   ├── tables/
    │   │   ├── accuracy_comparison.csv
    │   │   └── final_forecast.csv
    │   └── figures/
    │       ├── actual_series_plot.png
    │       ├── decomposition_plot.png
    │       ├── naive_forecast_plot.png
    │       ├── moving_average_plot.png
    │       ├── weighted_moving_average_plot.png
    │       ├── exponential_smoothing_plot.png
    │       ├── trend_adjusted_smoothing_plot.png
    │       ├── trend_projection_plot.png
    │       ├── seasonal_indices_plot.png
    │       ├── additive_decomposition_plot.png
    │       ├── multiplicative_decomposition_plot.png
    │       ├── regression_seasonal_dummy_plot.png
    │       ├── accuracy_comparison_plot.png
    │       └── superior_method_plot.png
    └── R/
        ├── data_import.R
        ├── forecasting_methods.R
        ├── accuracy_measures.R
        └── plots.R

---

## 14. Author

**Student Name:** Iclal Yucel  
**Student Number:** 138723012  
**Course:** Forecasting Methods  
**Term:** Spring 2026  
**GitHub:** https://github.com/iclal-yucel/tuik-unemployment-forecasting

