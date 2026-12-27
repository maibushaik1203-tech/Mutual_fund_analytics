-- Bluestock Mutual Fund Analytics Database Schema
-- Generated from the SQLite database

CREATE TABLE "1788499980509_304c1255_08_investor_transactions__3_" (
"investor_id" TEXT,
  "transaction_date" TEXT,
  "amfi_code" INTEGER,
  "transaction_type" TEXT,
  "amount_inr" INTEGER,
  "state" TEXT,
  "city" TEXT,
  "city_tier" TEXT,
  "age_group" TEXT,
  "gender" TEXT,
  "annual_income_lakh" REAL,
  "payment_mode" TEXT,
  "kyc_status" TEXT
);

CREATE TABLE "1788499982117_e3d6ab98_09_portfolio_holdings" (
"amfi_code" INTEGER,
  "stock_symbol" TEXT,
  "stock_name" TEXT,
  "sector" TEXT,
  "weight_pct" REAL,
  "market_value_cr" REAL,
  "current_price_inr" REAL,
  "portfolio_date" TEXT
);

CREATE TABLE "1788499982615_f9647ab2_10_benchmark_indices" (
"date" TEXT,
  "index_name" TEXT,
  "close_value" REAL
);

CREATE TABLE "1788499983024_b042c300_01_fund_master" (
"amfi_code" INTEGER,
  "fund_house" TEXT,
  "scheme_name" TEXT,
  "category" TEXT,
  "sub_category" TEXT,
  "plan" TEXT,
  "launch_date" TEXT,
  "benchmark" TEXT,
  "expense_ratio_pct" REAL,
  "exit_load_pct" REAL,
  "min_sip_amount" INTEGER,
  "min_lumpsum_amount" INTEGER,
  "fund_manager" TEXT,
  "risk_category" TEXT,
  "sebi_category_code" TEXT
);

CREATE TABLE "1788499983331_4389156d_02_nav_history" (
"amfi_code" INTEGER,
  "date" TEXT,
  "nav" REAL
);

CREATE TABLE "1788499984134_b0cbf625_03_aum_by_fund_house" (
"date" TEXT,
  "fund_house" TEXT,
  "aum_lakh_crore" REAL,
  "aum_crore" INTEGER,
  "num_schemes" INTEGER
);

CREATE TABLE "1788499984405_d702a6c6_04_monthly_sip_inflows" (
"month" TEXT,
  "sip_inflow_crore" INTEGER,
  "active_sip_accounts_crore" REAL,
  "new_sip_accounts_lakh" REAL,
  "sip_aum_lakh_crore" REAL,
  "yoy_growth_pct" REAL
);

CREATE TABLE "1788499984721_4b860901_05_category_inflows" (
"month" TEXT,
  "category" TEXT,
  "net_inflow_crore" REAL
);

CREATE TABLE "1788499985036_da4a0c4a_06_industry_folio_count" (
"month" TEXT,
  "total_folios_crore" REAL,
  "equity_folios_crore" REAL,
  "debt_folios_crore" REAL,
  "hybrid_folios_crore" REAL,
  "others_folios_crore" REAL
);

CREATE TABLE "1788499985420_bb134abf_07_scheme_performance" (
"amfi_code" INTEGER,
  "scheme_name" TEXT,
  "fund_house" TEXT,
  "category" TEXT,
  "plan" TEXT,
  "return_1yr_pct" REAL,
  "return_3yr_pct" REAL,
  "return_5yr_pct" REAL,
  "benchmark_3yr_pct" REAL,
  "alpha" REAL,
  "beta" REAL,
  "sharpe_ratio" REAL,
  "sortino_ratio" REAL,
  "std_dev_ann_pct" REAL,
  "max_drawdown_pct" REAL,
  "aum_crore" INTEGER,
  "expense_ratio_pct" REAL,
  "morningstar_rating" INTEGER,
  "risk_grade" TEXT
);

CREATE TABLE "axis_bluechip_nav" (
"date" TEXT,
  "nav" REAL
);

CREATE TABLE "hdfc_top100_direct_nav" (
"date" TEXT,
  "nav" REAL
);

CREATE TABLE "hdfc_top_100_direct_nav" (
"date" TEXT,
  "nav" REAL
);

CREATE TABLE "icici_bluechip_nav" (
"date" TEXT,
  "nav" REAL
);

CREATE TABLE "kotak_bluechip_nav" (
"date" TEXT,
  "nav" REAL
);

CREATE TABLE mutual_fund_aum (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    scheme_name TEXT,
    report_date TEXT,
    aum REAL
);

CREATE TABLE mutual_fund_nav (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    scheme_name TEXT,
    nav_date TEXT,
    nav REAL
);

CREATE TABLE "nippon_large_cap_nav" (
"date" TEXT,
  "nav" REAL
);

CREATE TABLE "sbi_bluechip_nav" (
"date" TEXT,
  "nav" REAL
);

CREATE TABLE sip_inflows (
    id INTEGER PRIMARY KEY AUTOINCREMENT,
    report_date TEXT,
    category TEXT,
    inflow REAL
);
