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

# Independent variable: Gender (nominal: Female / Male)
# Dependent variable:   Total Amount (continuous) = Quantity x Price per Unit
sales <- sales %>%
  mutate(Gender = factor(Gender, levels = c("Female", "Male")))
str(sales)

# Descriptive statistics
desc <- sales %>%
  group_by(Gender) %>%
  summarise(
    n      = n(),
    mean   = mean(`Total Amount`),
    sd     = sd(`Total Amount`),
    median = median(`Total Amount`),
    min    = min(`Total Amount`),
    max    = max(`Total Amount`)
  )
print(desc)

