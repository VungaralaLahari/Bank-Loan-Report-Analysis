# Bank Loan Report Analysis (MySQL + Tableau)

An analysis of 38,576 loan applications issued in 2021, using MySQL for the KPI queries and Tableau for the dashboards.

## What is in this repo

| File | What it is |
|---|---|
| `bank_loan_analysis.sql` | Table creation, data load and all KPI queries |
| `financial_loan.csv` | The loan data (38,576 rows, 24 columns, January to December 2021) |
| `Report.twb` | Tableau workbook with 3 dashboards: Overview, Summary, Details |

## Business questions

1. How many applications came in, how much was funded and how much has been received?
2. How do average interest rate and debt-to-income ratio (DTI) change from month to month?
3. What share of the portfolio is good (Fully Paid or Current) and what share is bad (Charged Off)?
4. How do loans differ by term, state, employment length, home ownership and purpose?

## Key figures

- Total applications: 38,576
- Total funded amount: about $435.8M
- Total amount received: about $473.1M
- Good loans: 86.2% | Bad loans (Charged Off): 13.8%

## How the queries are organised

- **Headline KPIs:** total applications, funded amount, amount received, average interest rate, average DTI.
- **Month-to-date and previous month:** December 2021 is treated as the current month and November 2021 as the previous month.
- **Good vs bad loans:** counts, funded amount and amount received for each group.
- **Breakdowns:** monthly trend, state, term, employment length, home ownership and purpose.

## Assumptions

- Loans with status `Current` are counted as good loans because they are up to date, but they have not finished, so some may still default.
- Month-to-date figures are hard-coded to December and November 2021.

## How to run

1. Run the `CREATE DATABASE` and `CREATE TABLE` statements in `bank_loan_analysis.sql`.
2. Change the file path in `LOAD DATA LOCAL INFILE` to where `financial_loan.csv` is saved.
3. Run the queries one by one.
4. Open `Report.twb` in Tableau and point it to `financial_loan.csv` if it asks for the data source.
