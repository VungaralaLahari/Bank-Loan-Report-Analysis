# Insights, Recommendations & Business Decisions

**Bank Loan Report Analysis** · 38,576 loans · $435.8M funded · Jan–Dec 2021

This document answers three questions: **what the dashboard says**, **what it means**, and **what the business should do about it**.

---

## Executive Summary

The portfolio grew steadily through 2021 and is profitable, but the margin is thinner than the headline numbers suggest.

| Metric | Value | Read |
|---|---:|---|
| Loans issued | 38,576 | +85% from January to December |
| Funded amount | $435.76M | $25.0M → $54.0M per month |
| Amount received | $473.07M | 108.6% of funded |
| Gross lifetime margin | **8.56%** | Before operating costs |
| Charge-off rate | **13.82%** | 5,333 loans |
| Recovery on charged-off principal | **56.9%** | $37.28M of $65.53M |
| Net loss from defaults | **$28.25M** | Not $65.53M |
| Expected loss (rate × LGD) | **5.96%** | Of funded amount |
| **Risk-adjusted margin** | **≈ 2.6%** | Thin. Very little buffer. |

**Bottom line:** this is a healthy but concentrated book with a **pricing gap in 60-month loans** and **one loss-making product (small business)**. Fixing those two things protects an estimated **$9M of lifetime margin** on a $436M portfolio — roughly 2 percentage points — without touching the safest and largest segment.

---

## 1. Portfolio at a Glance

### 1.1 The five headline KPIs

| KPI | Total | MTD (Dec) | MoM | Interpretation |
|---|---:|---:|---:|---|
| Total Loan Applications | 38,576 | 4,314 | ▲ 6.9% | Demand is rising every month |
| Total Funded Amount | $435.76M | $54.0M | ▲ 13.0% | Exposure growing faster than application count |
| Total Amount Received | $473.07M | $58.1M | ▲ 15.8% | Collections outpacing funding |
| Average Interest Rate | 12.05% | 12.4% | ▲ 3.5% | Price of risk rising — check whether it is mix or pricing |
| Average DTI | 13.33% | 13.7% | ▲ 2.7% | Slightly more stretched borrowers entering |

**What I take from this:** funded amount growing 2× faster than application count means **average loan size is rising**, not just customer count. Larger tickets concentrate exposure. That deserves a look before it becomes a trend.

### 1.2 Good vs bad

| | Loans | Share | Funded | Received | Recovery |
|---|---:|---:|---:|---:|---:|
| Good (Fully Paid + Current) | 33,243 | 86.2% | $370.22M | $435.79M | 117.7% |
| Bad (Charged Off) | 5,333 | 13.8% | $65.53M | $37.28M | 56.9% |

Every $1 lent to a good borrower returns **$1.18**. Every $1 lent to a bad borrower returns **$0.57**. That 43-cent gap is the loss-given-default, and it is why a 13.8% bad rate is survivable at all.

---

## 2. What the Dashboard Told Me — Ten Findings

### Finding 1 — Grade is the strongest predictor, and the model is working

| Grade | Loans | Charge-off | Avg rate | vs portfolio |
|---|---:|---:|---:|---:|
| A | 9,689 | 5.7% | 7.35% | 0.41× |
| B | 11,674 | 11.5% | 11.03% | 0.83× |
| C | 7,904 | 16.0% | 13.55% | 1.16× |
| D | 5,182 | 20.7% | 15.71% | 1.50× |
| E | 2,786 | 24.8% | 17.71% | 1.80× |
| F | 1,028 | 30.3% | 19.74% | 2.20× |
| G | 313 | 31.3% | 21.40% | 2.27× |

A clean, monotonic ladder with **no reversals** and a **5.5× spread** from A to G. Whatever the bank is doing to grade borrowers, it is discriminating correctly.

**Why it matters:** grade-based policy (limits, pricing, manual review) is the single highest-leverage lever available. You do not need a new model to improve this book — you need to *use the existing grade more aggressively*.

---

### Finding 2 — 60-month loans are the biggest unpriced risk

| Term | Share of loans | Charge-off | Avg rate | Share of all charge-offs |
|---|---:|---:|---:|---:|
| 36 months | 73.2% | 10.7% | 11.03% | 56.8% |
| 60 months | 26.8% | **22.3%** | 14.83% | **43.2%** |

27% of the volume produces 43% of the losses, for a rate premium of only **3.8 points**.

**Expected-loss math (LGD = 43.1%)**

| | 36 months | 60 months |
|---|---:|---:|
| Charge-off rate | 10.7% | 22.3% |
| Expected loss | 4.61% | **9.61%** |
| Interest rate | 11.03% | 14.83% |
| **Risk-adjusted margin** | **6.42 pp** | **5.22 pp** |

The long-term product has a *lower* risk-adjusted margin despite charging 3.8 points more. At every grade, 60-month is worse: grade B 16.2% vs 10.2%, grade D 25.6% vs 17.5%, grade E 27.1% vs 19.7%.

**Why it matters:** this is the clearest, fastest, most defensible fix in the dataset. No new data, no new system, fully reversible.

---

### Finding 3 — Small business is the only line collecting less than it lent

| Purpose | Loans | Funded | Collected | Collected/Funded | Charge-off |
|---|---:|---:|---:|---:|---:|
| **Small business** | 1,776 | $24.12M | $23.81M | **98.7%** | **25.6%** |
| Other | 3,824 | $31.16M | $33.29M | 106.8% | 15.4% |
| Renewable energy | 94 | $0.85M | $0.90M | 106.3% | 18.1% |
| Debt consolidation | 18,214 | $232.46M | $253.80M | 109.2% | 14.6% |
| Credit card | 4,998 | $58.89M | $65.21M | 110.7% | 10.2% |
| Major purchase | 2,110 | $17.25M | $18.68M | 108.3% | 9.8% |

Every other purpose has returned more than it lent. Small business has not — and its charge-off rate is nearly double the portfolio, on a sample large enough (1,776 loans) to be credible rather than noise.

**Why it matters:** this is a subsidy, not a product. Every additional dollar lent here is expected to lose money on a risk-adjusted basis.

---

### Finding 4 — Debt consolidation is half the book

18,214 loans (**47.2%**) and **$232.5M funded (53.4%)**, at 14.6% charge-off — slightly worse than the 13.8% average, but the real issue is size, not rate.

**Why it matters:** debt consolidation is a *cyclical* borrower behaviour — it rises in recessions when people are squeezed, which is exactly when losses also rise. A 53% concentration in a pro-cyclical product means the portfolio's fate is decided by one behaviour.

---

### Finding 5 — Income works as a risk signal, and is under-used

| Annual income | Loans | Share | Charge-off |
|---|---:|---:|---:|
| Under $25K | 2,276 | 5.9% | **17.8%** |
| $25K–$50K | 12,691 | 32.9% | 15.7% |
| $50K–$75K | 11,789 | 30.6% | 13.8% |
| $75K–$100K | 6,184 | 16.0% | 11.6% |
| $100K–$150K | 4,101 | 10.6% | 10.4% |
| Over $150K | 1,521 | 3.9% | 10.5% |

A 1.7× spread from the poorest to the richest band, and a monotonic decline — a textbook risk variable.

**Why it matters:** borrowers under $50K are **38.8% of the book** at **~16% charge-off**. A loan-to-income cap in that band is a targeted intervention, not a blanket restriction.

---

### Finding 6 — DTI works, but the field is capped and cannot be trusted fully

| DTI band | Loans | Charge-off |
|---|---:|---:|
| 0–5% | 4,800 | 11.7% |
| 5–10% | 7,830 | 12.1% |
| 10–15% | 9,653 | 13.9% |
| 15–20% | 8,851 | 15.0% |
| 20–25% | 6,623 | 15.9% |
| 25–30% | 646 | 12.2% |

Monotonic up to 25%, then it reverses in a thin bucket. The maximum value in the entire dataset is **29.99%**, which strongly suggests the source system caps the field at 30%.

**Why it matters:** the borrowers a lender most needs to see — the genuinely over-indebted — are invisible. DTI should be treated as a supporting variable until the cap is removed upstream. This is a **data-governance issue**, not an analysis issue.

---

### Finding 7 — Verification marks risk; it does not reduce it

| Verification status | Loans | Charge-off | Avg rate | Avg DTI |
|---|---:|---:|---:|---:|
| Not Verified | 16,464 | 12.2% | 11.23% | 13.04% |
| Source Verified | 9,777 | 14.1% | 12.12% | 12.65% |
| Verified | 12,335 | **15.7%** | 13.09% | 14.24% |

Verified loans default *more* than unverified ones. The explanation is in the other columns: they also price higher and carry higher DTI, meaning the bank verifies the applications it already suspects.

**Why it matters:** verification is being used as a *risk response*, not a *risk filter*. Two consequences: "Verified" must never be reported as a safety flag, and **43% of loans never being verified** is a genuine operational gap.

---

### Finding 8 — Recovery is doing invisible heavy lifting

| | Amount |
|---|---:|
| Charged-off principal | $65.53M |
| Recovered afterwards | $37.28M |
| **Recovery rate** | **56.9%** |
| **Net loss** | **$28.25M** |

Without that recovery engine, the same portfolio would show a 14.6% lifetime loss instead of 6.0%.

**Why it matters:** collections is not a back-office cost centre — it is the difference between a viable book and an unviable one. **Every +1 point of recovery rate ≈ $0.65M** on this book, which is more than most pricing tweaks deliver in a year.

---

### Finding 9 — The book is concentrated in four ways

| Dimension | Concentration |
|---|---|
| Purpose | Debt consolidation = 53.4% of funded |
| Geography | Top 5 states = 46.3% of loans (CA alone 17.9%) |
| Housing | Rent + mortgage = 92.4% of borrowers |
| Employment | 10+ years = 23% of loans and 29% of collections |

**Why it matters:** concentration is efficient while it works and catastrophic when the dominant segment turns. Diversification is the structural fix for the thin-margin problem.

---

### Finding 10 — State risk is mostly a small-sample illusion

| State | Loans | Charge-off | Verdict |
|---|---:|---:|---|
| Nebraska | 5 | 60.0% | **Noise** — ignore |
| Nevada | 482 | 21.0% | Worth watching |
| Alaska | 78 | 19.2% | Noise (small n) |
| **Florida** | **2,773** | **17.3%** | **Genuine issue** |
| Idaho | 6 | 16.7% | Noise — ignore |
| California | 6,894 | 15.3% | Slightly above average, high volume |
| New York | 3,701 | 12.6% | Normal |
| Texas | 2,664 | 11.3% | Best large market |

Only **Florida** is both high-volume and materially above average. Nevada is directionally interesting but small.

**Why it matters:** a report that ranks all 40 states by charge-off rate without a volume filter will send the risk committee chasing Nebraska. Always apply `HAVING COUNT(id) >= 100` before ranking.

---

## 3. What's Working

- **The credit model discriminates properly.** Monotonic A→G risk ladder, no reversals.
- **Volume growth is real and consistent.** Every single month higher than the last.
- **Collections exceed funding** by 8.6% before costs.
- **Recovery is strong** at 56.9% — better than most unsecured consumer books.
- **The safest segments are the biggest.** Grade A+B = 55% of loans at 8.9% blended charge-off.
- **Pricing is risk-based and visible at row level** (7.35% at A → 21.40% at G).

---

## 4. What's Worrying

1. **A 2.6% risk-adjusted margin** — almost no buffer for a downturn.
2. **60-month loans underpriced by roughly 4 points** relative to their risk.
3. **Small business loses money** on a risk-adjusted basis.
4. **53% concentration** in one cyclical purpose.
5. **DTI capped at 30%** — a governance gap that hides the riskiest borrowers.
6. **43% of loans never income-verified.**
7. **Every KPI accelerating in Q4** — classic "growth now, losses later" pattern; December's charge-off rate (15.0%) is already the second highest of the year.
8. **No recovery metric on the dashboard**, despite it being worth ~$0.65M per point.

---

## 5. Recommendations & Business Decisions

| # | Priority | Recommendation | Owner | Expected impact | Success metric |
|---|---|---|---|---|---|
| 1 | **Now** | Reprice 60-month loans **+4 pp** (or restrict to grade A–C) | Chief Risk Officer | **$4–6M** of expected lifetime loss avoided | 60-month charge-off < 18% in 12 months |
| 2 | **Now** | **Pause small business** originations; rebuild pricing with business income | Head of Credit | Stops the only loss-making product line | Small business charge-off < 15% |
| 3 | **This quarter** | Loan-to-income cap (35%) for borrowers under $50K | Underwriting | **1.5–2 pp** portfolio charge-off reduction | Sub-$50K charge-off < 14% |
| 4 | **This quarter** | Add **recovery rate** as a board-level KPI | Collections | +1 pp ≈ **$0.65M** | Recovery rate > 62% |
| 5 | **Next quarter** | 40% concentration limit on debt consolidation | Portfolio Management | Reduces systemic single-product risk | Concentration ≤ 40% for 2 quarters |
| 6 | **Next quarter** | Require income verification for > $10K and grade C or below | Operations | Better data; deters misrepresentation | Verification rate > 75% |
| 7 | **Next quarter** | Florida & Nevada override: +1.5 pp pricing or manual review | Regional Credit | Prices a known geographic risk | FL charge-off < 15% |
| 8 | **Next 12 months** | Diversify into OWN / mortgage borrowers and under-penetrated states | Growth / Marketing | Lowers loss correlation across the book | OWN share > 10% of new volume |

### 5.1 The three decisions I would make first

**Decision 1 — Fix the 60-month product this quarter.**
Largest risk-adjusted value gap in the data; needs no new data, no new system, no customer communication. Only a pricing-table change and an underwriting rule. It is reversible, which makes it easy to approve.

```
Current   : 14.83% rate | 22.3% charge-off | LGD 43.1%
            expected loss = 9.61%  →  margin 5.22 pp
Proposed  : 18.83% rate (+4 pp)
            expected loss = 9.61%  →  margin 9.22 pp
```

**Decision 2 — Exit small business, or rebuild it completely.**
Two options: stop, or re-underwrite with a business-income model instead of personal income. It must not continue as-is, because every additional dollar lent there is expected to lose money.

**Decision 3 — Make recovery a first-class KPI.**
The gap between 56.9% and 62% recovery is **$3.3M of pure margin** on the current book — more than any pricing tweak delivers in a year, and it costs one collections hire. Put it on the Summary page next to the bad-loan donut, because that is where the loss is being managed.

### 5.2 Impact sizing

| Action | Volume given up | Loss avoided | Net effect |
|---|---:|---:|---:|
| Reprice 60-month +4 pp | ~15–20% of 60-month volume (~$8–10M) | $4–6M expected loss | Positive; retain the safe 80% |
| Pause small business | $24.1M funded per year | ~$1.5M annual loss eliminated | Positive in year 1 |
| Income cap < $50K | ~$109M of annual volume | ~$1–2M per year | Positive but material volume cost — pilot first |
| Recovery +5 pp | none | $3.3M | Strongly positive; lowest cost |

**Combined:** roughly **$9M of lifetime margin protected** on a $436M book — about **2 points** — while giving up around $30M of annual volume. The trade is worth making because the volume given up sits in the worst-performing segments, not the best.

---

## 6. What to Monitor After the Changes

| Metric | Current | Target (12 months) | Why this one |
|---|---:|---:|---|
| Portfolio charge-off rate | 13.8% | < 11.5% | Headline risk number |
| 60-month charge-off rate | 22.3% | < 18.0% | Direct measure of Decision 1 |
| Small business funded volume | $24.1M | < $10M or exit | Direct measure of Decision 2 |
| Recovery rate | 56.9% | > 62% | Direct measure of Decision 3 |
| Debt consolidation share | 53.4% | ≤ 40% | Concentration guardrail |
| Verification rate | 57.2% | > 75% | Underwriting discipline |
| Risk-adjusted margin | 2.6% | > 4.0% | Is the book worth running? |
| Approval rate | not in data | — | The leading indicator of tomorrow's losses |

**Guardrails** — if any of these move, the decision was wrong and should be reversed:
- Approval volume falls more than 25% → the repricing is too aggressive.
- Grade A–C share of 60-month volume falls below 80% → restriction is biting the safe borrowers.
- Average loan size falls more than 15% → the income cap is strangling the core.

---

## 7. Data Limitations (state these before anyone else does)

| Limitation | Consequence |
|---|---|
| No charge-off dates | Cannot build vintage curves or month-on-book analysis |
| `Current` loans counted as good | Overstates good share: 86.2% vs **83.3%** if only settled loans count |
| DTI capped at 29.99% | Highest-risk borrowers invisible in the key affordability field |
| Totals as of extract date | December 2021 loans have barely started repaying |
| Single year, single application type | No seasonality baseline; no joint applications |
| No rejected applications | Cannot test whether credit policy is too tight or too loose |
| No cost data | No opex, funding cost or fees — "margin" here is gross, not net profit |
| No fraud flags | Cannot separate genuine default from first-payment default fraud |

---

## 8. The One-Paragraph Version (for an email or a slide)

> We issued 38,576 loans worth $435.8M in 2021 and collected $473.1M — an 8.6% gross margin. After $28.3M of net default losses, the risk-adjusted margin is only about 2.6%, so growth alone will not fix this book. Two things will. First, our 60-month loans default at 22.3% but price just 3.8 points above 36-month loans, which under-prices their risk by roughly four points; repricing them protects $4–6M of lifetime margin. Second, small business is the only product collecting less than it lent (98.7%) at a 25.6% charge-off rate, and should be paused until it is re-underwritten. Our recovery team is quietly the strongest part of the operation at 56.9%, and every point we add there is worth $0.65M — so it belongs on the dashboard. I recommend we start with the repricing in Q1 and review small business after one quarter.

---

## 9. Appendix — Reference Tables

### A. Loan status summary

| Loan status | Loans | Amount received | Funded | Avg interest | Avg DTI |
|---|---:|---:|---:|---:|---:|
| Current | 1,098 | $24.20M | $18.87M | 15.1% | 14.7% |
| Charged Off | 5,333 | $37.28M | $65.53M | 13.9% | 14.0% |
| Fully Paid | 32,145 | $411.59M | $351.36M | 11.6% | 13.2% |
| **Grand total** | **38,576** | **$473.07M** | **$435.76M** | **12.0%** | **13.3%** |

### B. Monthly performance

| Month | Applications | Funded | Received | Charge-off % |
|---|---:|---:|---:|---:|
| Jan | 2,332 | $25.03M | $27.58M | 13.3% |
| Feb | 2,279 | $24.65M | $27.72M | 11.6% |
| Mar | 2,627 | $28.88M | $32.26M | 12.7% |
| Apr | 2,755 | $29.80M | $32.50M | 12.8% |
| May | 2,911 | $31.74M | $33.75M | 15.1% |
| Jun | 3,184 | $34.16M | $36.16M | 14.2% |
| Jul | 3,366 | $35.81M | $38.83M | 13.5% |
| Aug | 3,441 | $38.15M | $42.68M | 13.1% |
| Sep | 3,536 | $40.91M | $43.98M | 14.7% |
| Oct | 3,796 | $44.89M | $49.40M | 14.4% |
| Nov | 4,035 | $47.75M | $50.13M | 13.9% |
| Dec | 4,314 | $53.98M | $58.07M | 15.0% |

### C. Loan size and default

| Loan amount | Loans | Charge-off % |
|---|---:|---:|
| ≤ $2,500 | 2,384 | 13.6% |
| $2,500–$5,000 | 6,729 | 12.9% |
| $5,000–$10,000 | 12,578 | 12.4% |
| $10,000–$15,000 | 7,842 | 13.0% |
| $15,000–$20,000 | 4,507 | 16.2% |
| $20,000–$35,000 | 4,536 | **18.5%** |

Larger tickets default more — which reinforces the concern that average loan size is rising while funded amount grows twice as fast as application count.

### D. Definitions used

| Term | Definition in this project |
|---|---|
| Good loan | `loan_status IN ('Fully Paid','Current')` |
| Bad loan | `loan_status = 'Charged Off'` |
| Recovery rate | `SUM(total_payment) / SUM(loan_amount)` for charged-off loans |
| LGD | `1 − recovery rate` = 43.1% |
| Expected loss | `charge-off rate × LGD` |
| Gross margin | `(SUM(total_payment) − SUM(loan_amount)) / SUM(loan_amount)` |
| MTD | Latest month present in the data (December 2021) |
| PMTD | The month before MTD (November 2021) |

---

*Companion documents: [`README.md`](README.md) for the project overview, [`learn_project.docx`](learn_project.docx) for the full 56-page learning guide including SQL and Tableau tutorials and 75 interview questions.*
