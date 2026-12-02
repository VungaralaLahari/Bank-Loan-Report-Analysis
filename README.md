# Bank Loan Report Analysis

**An end-to-end SQL + Tableau project on 38,576 consumer loans worth $435.8M — measuring portfolio growth, good vs bad lending, and where the losses actually come from.**

<p align="left">
  <img alt="SQL" src="https://img.shields.io/badge/SQL-MySQL%208-4479A1?style=flat-square&logo=mysql&logoColor=white">
  <img alt="Tableau" src="https://img.shields.io/badge/Tableau-Desktop-E97627?style=flat-square&logo=tableau&logoColor=white">
  <img alt="Records" src="https://img.shields.io/badge/Records-38%2C576-1F3864?style=flat-square">
  <img alt="Funded" src="https://img.shields.io/badge/Funded-%24435.8M-1F3864?style=flat-square">
  <img alt="Pages" src="https://img.shields.io/badge/Dashboard-3%20pages-1F3864?style=flat-square">
</p>

---

## Table of Contents

- [Project Overview](#project-overview)
- [Dashboard](#dashboard)
- [Headline KPIs](#headline-kpis)
- [Key Findings](#key-findings)
- [Dataset](#dataset)
- [Tech Stack & Workflow](#tech-stack--workflow)
- [SQL Analysis](#sql-analysis)
- [Tableau Techniques Used](#tableau-techniques-used)
- [Repository Structure](#repository-structure)
- [How to Reproduce](#how-to-reproduce)
- [Limitations](#limitations)
- [What I'd Build Next](#what-id-build-next)
- [Documentation](#documentation)

---

## Project Overview

A consumer lender knows every detail of every individual loan, but has no single view of
**portfolio health**. Reporting is manual, monthly, and spreadsheet-based, so a risk trend is
spotted months after it starts.

This project turns one year of raw loan data (Jan–Dec 2021) into a repeatable decision tool:

| Question the business asks | Where it is answered |
|---|---|
| How much did we lend, and how much came back? | **Summary** page, 5 KPI cards |
| Are our loans good or bad? | **Summary** page, good/bad donuts |
| Where is the money coming from? | **Overview** page, 6 charts |
| Why is that segment risky? | Global filters + **Details** page |
| What should we actually do? | [`insights.md`](insights.md) |

The analysis covers **38,576 loans**, **$435.8M funded**, **$473.1M collected**, across
**24 fields**, **14 purposes**, **7 grades**, **40+ states** and **12 months**.

---

## Dashboard

### 1. Summary — portfolio in one glance

![Summary dashboard](Bank_Loan_Report_Summary.png)

Five headline KPIs with MTD and MoM movement, the good/bad loan split as two donuts, and a
loan-status crosstab showing amount received, funded amount, interest rate and DTI per status.

### 2. Overview — where the money comes from

![Overview dashboard](Bank_Loan_Report_OverView.png)

Six linked views driven by the **Select Measure** parameter: monthly trend, state map, term mix,
employment length, purpose and home ownership. Switching the dropdown re-renders every panel.

### 3. Details — loan-level traceability

![Details dashboard](Bank_Loan_Report_Details.png)

Row-level records behind every number, with the global filters carried over — filter to
Grade D on the Summary page and inspect exactly those loans here.

**Global filters:** Purpose · Grade · Verification Status

---

## Headline KPIs

| KPI | Total | MTD | MoM | What it tells you |
|---|---:|---:|---:|---|
| Total Loan Applications | **38.6K** | 4.3K | ▲ 6.9% | Demand — how many customers wanted money |
| Total Funded Amount | **$435.8M** | $54.0M | ▲ 13.0% | Exposure — how much capital is at risk |
| Total Amount Received | **$473.1M** | $58.1M | ▲ 15.8% | Cash in — the only KPI that is money in the bank |
| Average Interest Rate | **12.0%** | 12.4% | ▲ 3.5% | Price of risk — is pricing compensating for it |
| Average DTI | **13.3%** | 13.7% | ▲ 2.7% | Affordability — how stretched borrowers already are |

### Good vs Bad Loans

| Classification | Loans | Share | Funded | Received | Recovery on funded |
|---|---:|---:|---:|---:|---:|
| Good (Fully Paid + Current) | 33,243 | **86.2%** | $370.22M | $435.79M | 117.7% |
| Bad (Charged Off) | 5,333 | **13.8%** | $65.53M | $37.28M | 56.9% |
| **Total** | **38,576** | 100% | **$435.76M** | **$473.07M** | 108.6% |

---

## Key Findings

**1. The book is growing and thin-margined.**
Collections of $473.1M against $435.8M funded give an **8.56% lifetime gross margin**. Net of the
$28.25M actual default loss, the risk-adjusted margin is roughly **2.6% of principal** — before
operating costs. Growth is real; the buffer is not.

**2. Grade is the strongest predictor of default — and the credit model works.**
Charge-off rises monotonically from **5.7% (A)** to **31.3% (G)**, a 5.5× spread with no reversals.
That is exactly what a functioning risk model should produce.

**3. Term is the biggest underpriced risk in the book.**
60-month loans are 27% of volume but **43% of all charge-offs (22.3% vs 10.7%)**, while pricing only
**3.8 percentage points** higher. Expected loss at 60 months is 9.6% against a 14.8% rate.

**4. Debt consolidation is half the portfolio.**
18,214 loans (47%) and **53% of funded dollars**, at 14.6% charge-off. Its risk *is* the portfolio's
risk — a single-segment concentration problem.

**5. Small business is the only line collecting less than it lent.**
$24.1M funded, $23.8M collected (**98.7%**) and **25.6% charge-off** — the one segment where "stop"
is a defensible recommendation.

**6. Income and DTI both work, but DTI is truncated.**
Charge-off falls from 17.8% (income < $25K) to 10.4% (income > $100K). DTI rises with default up to
25% — but the field is **capped at 29.99%**, so the genuinely over-indebted tail is invisible.

**7. Verification marks risk, it does not reduce it.**
Verified loans charge off at **15.7%** vs **12.2%** for unverified — because the bank verifies the
applications it already suspects. 43% of loans are never verified.

**8. Recovery is doing invisible heavy lifting.**
56.9% of charged-off principal is later recovered, cutting a $65.5M gross problem to a $28.25M net
one. Every point of recovery rate is worth ~$0.65M on this book.

**9. The book is concentrated.**
One purpose (53%), five states (46%), two housing types (93%), one employment bucket (23%).

**10. State-level risk is mostly noise — with real exceptions.**
Florida (**17.3%** on 2,773 loans) and Nevada (21.0% on 482) are genuine. Nebraska's 60% on 5 loans
is not. Always filter to `HAVING COUNT(id) >= 100`.

---

## Dataset

| Property | Value |
|---|---|
| Source file | `financial_loan.csv` |
| Rows | 38,576 |
| Columns | 24 |
| Period | 01 Jan 2021 – 12 Dec 2021 |
| Grain | One row = one funded loan |
| Target variable | `loan_status` (Fully Paid / Current / Charged Off) |

**Column groups**

- **Identifiers:** `id`, `member_id`
- **Borrower:** `address_state`, `emp_title`, `emp_length`, `annual_income`, `home_ownership`, `dti`
- **Loan:** `loan_amount`, `int_rate`, `installment`, `term`, `purpose`, `grade`, `sub_grade`, `application_type`
- **Dates:** `issue_date`, `last_payment_date`, `next_payment_date`, `last_credit_pull_date`
- **Outcome:** `loan_status`, `total_payment`, `total_acc`, `verification_status`

**Known data-quality issues (all documented and handled)**

| Issue | Evidence | Handling |
|---|---|---|
| Dates stored as text | `issue_date = '11-02-2021'` | `STR_TO_DATE(issue_date, '%d-%m-%Y')` |
| Leading space in term | `' 60 months'` | `TRIM(term)` |
| Rates stored as decimals | `0.1527` = 15.27% | multiply by 100 for display |
| DTI capped | max = `0.2999` | treated as ordinal, documented |
| Income outliers | max `$6,000,000` | median reported ($60K) |
| Tiny state samples | 3–9 loans in 4 states | `HAVING COUNT(id) >= 100` |
| Free-text job titles | thousands of variants | excluded from the analysis |
| Open loans in "good" | 1,098 `Current` loans | called out as a limitation |

---

## Tech Stack & Workflow

```
financial_loan.csv  (38,576 rows x 24 cols)
        │
        │  LOAD DATA LOCAL INFILE
        ▼
MySQL  bank.financial_loan  (explicit schema, typed columns)
        │
        │  SQL: aggregate, filter, bucket, calculate
        ▼
KPI result sets  (5 headline + 9 segment breakdowns)
        │
        │  Tableau connection
        ▼
3-page dashboard  Summary | Overview | Details
        │
        ▼
insights.md  →  business decision
```

| Layer | Tool | Purpose |
|---|---|---|
| Storage | MySQL 8 | Typed schema, single source of truth |
| Transformation | SQL | Aggregation, segmentation, KPI logic |
| Visualisation | Tableau Desktop | Interactive dashboard |
| Documentation | Python + `python-docx` | Learning guide generation |

---

## SQL Analysis

The full query file is [`SQL.sql`](SQL.sql), organised into commented sections. It contains 20+
queries covering:

| Section | What it produces |
|---|---|
| Setup | Database, typed table, `LOAD DATA INFILE` |
| Headline KPIs | Applications, funded, received, rate, DTI |
| MTD / PMTD | Current vs previous month for every KPI |
| Good / Bad loans | Count, percentage, funded amount, received |
| Loan status pivot | The Summary page crosstab |
| Monthly trend | 12 rows: applications, funded, received |
| State analysis | Volume and value by state |
| Term / purpose / employment / ownership | Segment breakdowns |
| Purpose within grade | The filtered-view query pattern |

### Techniques worth highlighting

**Conditional aggregation** — good and bad loans in one pass:

```sql
SELECT COUNT(CASE WHEN loan_status IN ('Fully Paid','Current') THEN id END) AS Good_Loans,
       COUNT(CASE WHEN loan_status = 'Charged Off'              THEN id END) AS Bad_Loans
FROM financial_loan;
```

**Percentage with safe division** — the `100.0` is deliberate:

```sql
SELECT ROUND(COUNT(CASE WHEN loan_status = 'Charged Off' THEN id END) * 100.0
             / COUNT(id), 2) AS Bad_Loan_Percentage
FROM financial_loan;
-- 13.82
```

**Text dates to real dates:**

```sql
SELECT MONTH(STR_TO_DATE(issue_date, '%d-%m-%Y'))     AS Month_No,
       MONTHNAME(STR_TO_DATE(issue_date, '%d-%m-%Y')) AS Month_Name,
       COUNT(id) AS Applications, SUM(loan_amount) AS Funded
FROM financial_loan
GROUP BY Month_No, Month_Name
ORDER BY Month_No;
```

**Charge-off rate by grade with a minimum sample size** (the query that drives the main finding):

```sql
SELECT grade,
       COUNT(id)                                        AS Loans,
       ROUND(AVG(loan_status = 'Charged Off') * 100, 1) AS Charge_Off_Pct,
       ROUND(AVG(int_rate) * 100, 2)                    AS Avg_Rate
FROM financial_loan
GROUP BY grade
HAVING COUNT(id) >= 100
ORDER BY grade;
```

---

## Tableau Techniques Used

| Technique | Where | Why |
|---|---|---|
| **Calculated fields** | All KPIs | One definition, reused by every sheet |
| **Parameter + dynamic measure** | `Select Measure` dropdown | 6 charts answer 3 different questions |
| **LOD expression** | `{MAX([issue_date])}` | MTD/PMTD stay correct when new data arrives |
| **`DATEDIFF` + LOD** | `DATEDIFF('month',[issue_date],{MAX([issue_date])}) = 0` | "Current month" never hard-coded |
| **Conditional aggregation** | `COUNT(IF [Good vs Bad Loan]='Good Loan' THEN [id] END)` | Good/bad split in a single measure |
| **Separate filtered sheets** | Good / Bad donuts | Enables the single-arc percentage label |
| **Containers** | All three pages | Layout stays stable at other resolutions |
| **Navigation buttons** | Summary / Overview / Details | Single-app feel; sheet tabs hidden |
| **Global filters** | Purpose, Grade, Verification | Whole page re-renders as one view |
| **Number formatting** | `$435.8M`, `12.0%`, `38.6K` | Never show a stakeholder `435757875` |

---

## Repository Structure

```
bank_loan_report_analysis/
├── financial_loan.csv               raw data (38,576 loans)
├── SQL.sql                          full analysis, commented by section
├── Report.twb                       Tableau workbook (3 dashboards)
├── Bank_Loan_Report_Summary.png     dashboard capture
├── Bank_Loan_Report_OverView.png    dashboard capture
├── Bank_Loan_Report_Details.png     dashboard capture
├── learn_project.docx               56-page learning guide (SQL, Tableau, 75 interview Qs)
├── insights.md                      findings, recommendations, business decisions
├── README.md                        this file
└── scripts/                         generator for learn_project.docx
    ├── build_docx.py
    ├── helpers.py
    ├── part1.py · part2.py · part3.py
```

---

## How to Reproduce

### 1. Load the data

```sql
CREATE DATABASE bank;
USE bank;
-- run the CREATE TABLE block from SQL.sql
SET GLOBAL local_infile = 1;

LOAD DATA LOCAL INFILE 'C:/path/to/financial_loan.csv'
INTO TABLE financial_loan
FIELDS TERMINATED BY ',' ENCLOSED BY '"'
LINES TERMINATED BY '\n'
IGNORE 1 ROWS;
```

Verify: `SELECT COUNT(*) FROM financial_loan;` → **38,576**

### 2. Run the analysis

Execute [`SQL.sql`](SQL.sql) top to bottom, or run individual sections. Every query is
commented with the KPI it produces.

### 3. Open the dashboard

Open `Report.twb` in Tableau Desktop and point the connection at your local `bank` database
(or replace it with a Text file connection to `financial_loan.csv`).

### 4. Regenerate the learning guide (optional)

```bash
cd scripts
pip install python-docx
python build_docx.py
```

---

## Limitations

- **No charge-off dates** in the data, so vintage curves and month-on-book analysis are not possible.
- **`Current` loans are counted as good**, which overstates the good share (83.3% if only settled loans count).
- **DTI is capped at 29.99%** — the highest-risk borrowers are invisible in this field.
- **Totals are as of the extract date**, so a December 2021 loan has barely begun repaying.
- **Single year, single application type** — no seasonality baseline and no joint applications.
- **No rejected applications**, so the counterfactual (was the credit policy right?) cannot be tested.
- **No cost data** — operating expense, funding cost and fees are outside the dataset.

> These are stated deliberately. An analysis that hides its limits is less trustworthy than one that names them.

---

## What I'd Build Next

1. **Charge-off rate by grade chart** — the most decision-relevant visual is not on the dashboard yet.
2. **Vintage curves** — requires charge-off dates; separates "bad cohort" from "young cohort".
3. **Expected-loss model** — logistic regression on grade, DTI, income, term, purpose, verification.
4. **Productionise** — database views, nightly refresh, three data-quality assertions.
5. **Time filter + targets** — turn the snapshot into a monitoring tool with plan-vs-actual.

---

## Documentation

| File | What it contains |
|---|---|
| [`learn_project.docx`](learn_project.docx) | 56-page guide: business context, dataset dictionary, SQL from zero, Tableau from zero, dashboard rebuild, 12 insights, 8 decisions, **75 interview questions**, glossary |
| [`insights.md`](insights.md) | Findings, recommendations, decision table, KPI watch-list |
| [`SQL.sql`](SQL.sql) | The analysis itself |

---

## Author

**Lahari** — Data Analytics Portfolio Project
*Tools: MySQL · Tableau · Excel · Python (documentation)*

If you found this useful, a ⭐ on the repo is appreciated.
