# 7COM1079 Team project - Analysis.R
# RQ: Is there a difference in the mean Total Amount per transaction
#     between female and male customers?
library(tidyverse)

# ---- 1. Load and check the data ----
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

p_box <- ggplot(sales, aes(x = Gender, y = `Total Amount`, fill = Gender)) +
  geom_boxplot(alpha = 0.7) +
  stat_summary(fun = mean, geom = "point", shape = 23, size = 3, fill = "white") +
  labs(title = "Transaction value by customer gender",
       subtitle = "Diamond marks the group mean",
       x = "Customer gender",
       y = "Total amount per transaction (currency units)") +
  theme_minimal()
p_box

p_hist <- ggplot(sales, aes(x = `Total Amount`, fill = Gender)) +
  geom_histogram(binwidth = 100, colour = "white") +
  facet_wrap(~Gender) +
  labs(title = "Distribution of transaction values by gender",
       x = "Total amount per transaction (currency units)",
       y = "Number of transactions") +
  theme_minimal()
p_hist

ggsave("fig1_boxplot.png", p_box, width = 7, height = 5, dpi = 300)
ggsave("fig2_histogram.png", p_hist, width = 7, height = 5, dpi = 300)

# ---- 4. Statistical tests ----
# Check normality in each group (H0: data are normally distributed)
cat("\nShapiro-Wilk test, Female:\n")
print(shapiro.test(sales$`Total Amount`[sales$Gender == "Female"]))
cat("\nShapiro-Wilk test, Male:\n")
print(shapiro.test(sales$`Total Amount`[sales$Gender == "Male"]))

# Normality is rejected, so the main test is the Wilcoxon rank-sum test
# H0: no difference in Total Amount between female and male customers
# H1: there is a difference between the two groups
cat("\nWilcoxon rank-sum test:\n")
print(wilcox.test(`Total Amount` ~ Gender, data = sales))

# Robustness check: Welch two-sample t-test on the group means
cat("\nWelch two-sample t-test (robustness check):\n")
print(t.test(`Total Amount` ~ Gender, data = sales))