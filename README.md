# 7COM1079 Retail Sales Analysis

Group project for 7COM1079. We test whether the mean transaction value
(Total Amount) differs between female and male customers.

## Research question
Is there a difference in the mean Total Amount per transaction between
female and male customers?

- H0: no difference in the mean Total Amount between the two groups
- H1: there is a difference

## Data
`retail_sales_dataset.csv`: 1,000 retail transactions, one per customer,
no missing values. Dependent variable: Total Amount (continuous).
Independent variable: Gender (nominal: Female / Male).

## Files
- `Analysis.R` - data checks, descriptive statistics, plots and tests
- `Slides_plots.R` - histogram with normal curve overlay for the slides
- `Rscript.log` - saved output of the analysis
- `7COM1079_Final_report.docx` - final report
- presentation slides (.pptx)

## How to run
1. Open the RStudio project `7COM1079-retail-sales-analysis.Rproj`.
2. Install tidyverse once: `install.packages("tidyverse")`.
3. Run `Analysis.R` (Ctrl + Shift + Enter) to print the results and save the figures.
4. To recreate the log: `Rscript Analysis.R > Rscript.log`.

## Team
Srinath Reddy Mucha, Sai Pujitha Pasupuleti, Sruthi Raj Bandi,
Satish Mandalapu, Arun Kappari