
# Mutual Fund Analytics - Data Dictionary

## 1. dim_fund
Stores mutual fund scheme details.

| Column | Description |
|---|---|
| amfi_code | Unique scheme code |
| fund_house | Fund company name |
| scheme_name | Mutual fund scheme name |
| category | Fund category |
| sub_category | Fund subcategory |
| plan | Direct or Regular plan |
| launch_date | Scheme launch date |
| benchmark | Benchmark index |
| expense_ratio_pct | Expense ratio |
| exit_load_pct | Exit load |
| risk_category | Risk classification |

## 2. dim_date
Stores calendar date information.

| Column | Description |
|---|---|
| date | Calendar date |
| year | Year |
| month | Month |
| day | Day |

## 3. fact_nav
Stores daily NAV information.

| Column | Description |
|---|---|
| amfi_code | Fund scheme code |
| date | NAV date |
| nav | Net Asset Value |

## 4. fact_transactions
Stores investor transaction information.

| Column | Description |
|---|---|
| transaction_id | Database transaction ID |
| investor_id | Investor identifier |
| transaction_date | Transaction date |
| amfi_code | Fund scheme code |
| transaction_type | Transaction type |
| amount_inr | Transaction amount |
| state | Investor state |
| city | Investor city |
| city_tier | City classification |
| age_group | Investor age group |
| gender | Investor gender |
| annual_income_lakh | Annual income |
| payment_mode | Payment method |
| kyc_status | KYC status |

## 5. fact_performance
Stores mutual fund performance metrics.

| Column | Description |
|---|---|
| amfi_code | Fund scheme code |
| scheme_name | Scheme name |
| return_1yr_pct | One-year return |
| return_3yr_pct | Three-year return |
| return_5yr_pct | Five-year return |
| benchmark_3yr_pct | Three-year benchmark return |
| alpha | Alpha value |
| beta | Beta value |
| sharpe_ratio | Sharpe ratio |
| sortino_ratio | Sortino ratio |
| std_dev_ann_pct | Annualized standard deviation |
| max_drawdown_pct | Maximum drawdown |
| aum_crore | Assets under management |

## 6. fact_aum
Stores fund house AUM information.

| Column | Description |
|---|---|
| date | Reporting date |
| fund_house | Fund house name |
| aum_lakh_crore | AUM in lakh crore |
| aum_crore | AUM in crore |
| num_schemes | Number of schemes |
