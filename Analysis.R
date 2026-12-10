# 7COM1079 Team project - Analysis.R
# RQ: Is there a difference in the mean Total Amount per transaction
#     between female and male customers?
library(tidyverse)

# ---- 1. Load and check the data (Srinath) ----
sales <- read_csv("retail_sales_dataset.csv", show_col_types = FALSE)
cat("Rows:", nrow(sales), "\n")
cat("Missing values:", sum(is.na(sales)), "\n")
cat("Duplicate rows:", sum(duplicated(sales)), "\n")
cat("Unique customers:", n_distinct(sales$`Customer ID`), "\n")

