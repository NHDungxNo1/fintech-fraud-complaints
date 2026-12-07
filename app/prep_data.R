# ------------------------------------------------------------
# Prepare a small data file for the Shiny app
# Run this from the analysis/ folder AFTER running the report chunks
# (Steps 1-5), so the `complaints` data frame (with company_type) exists.
# ------------------------------------------------------------

library(tidyverse)

complaints %>%
  filter(company_type != "Other") %>%                       # fintechs + banks only
  mutate(company = if_else(str_detect(company, "Chime"),    # merge the two Chime names
                           "Chime Financial Inc", company),
         response = as.character(response)) %>%
  select(month, company, company_type, fraud_type, response) %>%  # only what the app needs
  write_rds("../app/fraud_data.rds", compress = "gz")

# Check the result
fraud <- read_rds("../app/fraud_data.rds")
glimpse(fraud)
