# Data

The raw CFPB export (~1M complaints) is too large for GitHub and isn't committed.

1. Go to the [CFPB Consumer Complaint Database archive](https://www.consumerfinance.gov/foia-requests/foia-electronic-reading-room/cfpb-consumer-complaint-database-narratives-archive/).
2. Download **Export 2: May 2018 through April 2021** (`CCDB_Export_2_May_2018_through_April_2021.zip`).
3. Put the zip file (don't unzip it) here:

```
data/raw/CCDB_Export_2_May_2018_through_April_2021.zip
```

`readr::read_csv()` reads the zip file directly.

| | |
|---|---|
| Rows | 1,041,632 complaints |
| Columns | 16 |
| Period | May 2018 to April 2021 |
| License | U.S. government public data |
