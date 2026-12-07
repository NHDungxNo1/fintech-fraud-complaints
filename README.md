# When Scammers Strike: Fraud Complaints Against Fintechs vs. Banks

**Live app:** [Fraud Complaints Explorer](https://nhdungxno1.shinyapps.io/fraud-complaints-explorer/)

An end-to-end data analysis of Consumer Financial Protection Bureau (CFPB) complaints, comparing fraud complaints against app-based fintechs (PayPal, Block/Cash App, Coinbase, Chime) with nine large U.S. banks. The project goes from 1M+ raw complaints through cleaning and feature engineering to exploratory analysis and a deployed R Shiny dashboard.

## Why this project

Payment apps move money in seconds, which makes them convenient for customers and for scammers too. Someone in my own family was scammed through a payment app and couldn't get the money back. That made me ask two things: do fintech customers face more fraud than bank customers, and do companies actually help the victims?

## Key findings

| Question | Finding |
|---|---|
| Do fintechs get a higher share of fraud complaints? | **Yes.** 36% of fintech complaints involve fraud vs. 13% at banks, almost 3× as likely. |
| Do fraud victims get their money back? | It depends on the type of fraud. At banks, victims of **unauthorized** charges got monetary relief **28.4%** of the time, but **scam** victims (who sent the money themselves) only **8.2%**. |
| Did COVID-19 change things? | Fintech fraud complaints rose **180%** per month after March 2020 vs. **48%** at banks. |
| Is it just one bad company? | **No.** Every fintech has a higher fraud share than every bank. Block (Cash App) is highest at **55.8%**. |

## Data

- **Source:** [CFPB Consumer Complaint Database](https://www.consumerfinance.gov/data-research/consumer-complaints/), archived export (May 2018 to April 2021)
- **Raw size:** 1,041,632 complaints, 16 columns
- **After filtering:** 91,343 complaints about checking/savings accounts and money transfer services

The raw data file is too large for GitHub and isn't included. Download `CCDB_Export_2_May_2018_through_April_2021.zip` from the [CFPB archive](https://www.consumerfinance.gov/foia-requests/foia-electronic-reading-room/cfpb-consumer-complaint-database-narratives-archive/) and put it in `data/raw/` (see [`data/README.md`](data/README.md)).

## Methods

**Cleaning and feature engineering (R, tidyverse)**
- Filtered to the two payment-related products, then selected and renamed columns
- Converted types (`timely` to logical, categories to factors) and handled missing values without dropping valid fraud complaints
- Built a `fraud_type` feature (Scam / Unauthorized / Not fraud) from issue and sub-issue labels using regex
- Classified 638 company names as Fintech, Traditional bank, or Other with a lookup table and `left_join()`
- Checked for duplicates, impossible dates, and extreme response delays

**Analysis and visualization (ggplot2, plotly)**
- Stacked bar chart: fraud share by company type
- Heatmap: monetary relief rate by fraud type and company type
- Line chart: monthly fraud complaints before and after COVID-19
- Boxplot: fraud share per company

**Statistics (Shiny app)**
- 95% confidence interval for a proportion: `p ± 1.96 × sqrt(p(1 − p) / n)`
- Two-proportion hypothesis test (`prop.test()`) for comparing any two companies

## The Shiny app

[Fraud Complaints Explorer](https://nhdungxno1.shinyapps.io/fraud-complaints-explorer/) lets you:

- Choose which companies to compare and switch between **fraud share** and **refund rate for fraud victims**
- Filter by date range and show or hide 95% confidence intervals
- See a monthly trend chart of fintechs vs. banks
- Run a two-proportion test between any two companies

## Repository structure

```
├── analysis/
│   └── fraud_complaints_report.Rmd   # cleaning, EDA, statistics, conclusions
├── app/
│   ├── app.R                         # Shiny app (Fraud Complaints Explorer)
│   └── prep_data.R                   # builds app/fraud_data.rds from the cleaned data
├── data/
│   └── README.md                     # how to download the CFPB export
└── README.md
```

## How to run it

```r
install.packages(c("tidyverse", "lubridate", "plotly", "shiny"))
```

1. Download the CFPB export into `data/raw/` (see `data/README.md`).
2. Open `analysis/fraud_complaints_report.Rmd` in RStudio and knit it.
3. With `complaints` still in memory, run `app/prep_data.R` from the `analysis/` folder.
4. Launch the app with `shiny::runApp("app")` from the repo root.

## Tech stack
R · tidyverse (dplyr, tidyr, stringr, readr) · lubridate · ggplot2 · plotly · Shiny · R Markdown · shinyapps.io

## Limitations

- Complaints are voluntary, so they don't represent every customer.
- Consumers pick their own complaint category, so some scams may be labeled as unauthorized and the other way round.
- The fintech group has only four companies and is mostly PayPal and Block.
- Counts aren't adjusted for customer base size, so I compare shares within each group, not overall fraud risk.

## Future work

- Extend the analysis with 2021 to 2026 CFPB data
- Use NLP on complaint narratives to classify scams more accurately
- Build a model to predict whether a complaint is fraud-related

## Author

**Vincent Ngo**, Data Science, Arizona State University
[LinkedIn](http://linkedin.com/in/hoangdungngo) · [GitHub](https://github.com/NHDungxNo1)
