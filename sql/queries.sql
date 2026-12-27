-- Bluestock Mutual Fund Analytics SQL Queries

-- 1. List all database tables
SELECT name FROM sqlite_master WHERE type='table';

-- Row count: 1788499980509_304c1255_08_investor_transactions__3_
SELECT COUNT(*) AS total_rows FROM "1788499980509_304c1255_08_investor_transactions__3_";

-- Preview records: 1788499980509_304c1255_08_investor_transactions__3_
SELECT * FROM "1788499980509_304c1255_08_investor_transactions__3_" LIMIT 10;

-- Row count: 1788499982117_e3d6ab98_09_portfolio_holdings
SELECT COUNT(*) AS total_rows FROM "1788499982117_e3d6ab98_09_portfolio_holdings";

-- Preview records: 1788499982117_e3d6ab98_09_portfolio_holdings
SELECT * FROM "1788499982117_e3d6ab98_09_portfolio_holdings" LIMIT 10;

-- Row count: 1788499982615_f9647ab2_10_benchmark_indices
SELECT COUNT(*) AS total_rows FROM "1788499982615_f9647ab2_10_benchmark_indices";

-- Preview records: 1788499982615_f9647ab2_10_benchmark_indices
SELECT * FROM "1788499982615_f9647ab2_10_benchmark_indices" LIMIT 10;

-- Row count: 1788499983024_b042c300_01_fund_master
SELECT COUNT(*) AS total_rows FROM "1788499983024_b042c300_01_fund_master";

-- Preview records: 1788499983024_b042c300_01_fund_master
SELECT * FROM "1788499983024_b042c300_01_fund_master" LIMIT 10;

-- Row count: 1788499983331_4389156d_02_nav_history
SELECT COUNT(*) AS total_rows FROM "1788499983331_4389156d_02_nav_history";

-- Preview records: 1788499983331_4389156d_02_nav_history
SELECT * FROM "1788499983331_4389156d_02_nav_history" LIMIT 10;

-- Row count: 1788499984134_b0cbf625_03_aum_by_fund_house
SELECT COUNT(*) AS total_rows FROM "1788499984134_b0cbf625_03_aum_by_fund_house";

-- Preview records: 1788499984134_b0cbf625_03_aum_by_fund_house
SELECT * FROM "1788499984134_b0cbf625_03_aum_by_fund_house" LIMIT 10;

-- Row count: 1788499984405_d702a6c6_04_monthly_sip_inflows
SELECT COUNT(*) AS total_rows FROM "1788499984405_d702a6c6_04_monthly_sip_inflows";

-- Preview records: 1788499984405_d702a6c6_04_monthly_sip_inflows
SELECT * FROM "1788499984405_d702a6c6_04_monthly_sip_inflows" LIMIT 10;

-- Row count: 1788499984721_4b860901_05_category_inflows
SELECT COUNT(*) AS total_rows FROM "1788499984721_4b860901_05_category_inflows";

-- Preview records: 1788499984721_4b860901_05_category_inflows
SELECT * FROM "1788499984721_4b860901_05_category_inflows" LIMIT 10;

-- Row count: 1788499985036_da4a0c4a_06_industry_folio_count
SELECT COUNT(*) AS total_rows FROM "1788499985036_da4a0c4a_06_industry_folio_count";

-- Preview records: 1788499985036_da4a0c4a_06_industry_folio_count
SELECT * FROM "1788499985036_da4a0c4a_06_industry_folio_count" LIMIT 10;

-- Row count: 1788499985420_bb134abf_07_scheme_performance
SELECT COUNT(*) AS total_rows FROM "1788499985420_bb134abf_07_scheme_performance";

-- Preview records: 1788499985420_bb134abf_07_scheme_performance
SELECT * FROM "1788499985420_bb134abf_07_scheme_performance" LIMIT 10;

-- Row count: axis_bluechip_nav
SELECT COUNT(*) AS total_rows FROM "axis_bluechip_nav";

-- Preview records: axis_bluechip_nav
SELECT * FROM "axis_bluechip_nav" LIMIT 10;

-- Row count: hdfc_top100_direct_nav
SELECT COUNT(*) AS total_rows FROM "hdfc_top100_direct_nav";

-- Preview records: hdfc_top100_direct_nav
SELECT * FROM "hdfc_top100_direct_nav" LIMIT 10;

-- Row count: hdfc_top_100_direct_nav
SELECT COUNT(*) AS total_rows FROM "hdfc_top_100_direct_nav";

-- Preview records: hdfc_top_100_direct_nav
SELECT * FROM "hdfc_top_100_direct_nav" LIMIT 10;

-- Row count: icici_bluechip_nav
SELECT COUNT(*) AS total_rows FROM "icici_bluechip_nav";

-- Preview records: icici_bluechip_nav
SELECT * FROM "icici_bluechip_nav" LIMIT 10;

-- Row count: kotak_bluechip_nav
SELECT COUNT(*) AS total_rows FROM "kotak_bluechip_nav";

-- Preview records: kotak_bluechip_nav
SELECT * FROM "kotak_bluechip_nav" LIMIT 10;

-- Row count: mutual_fund_aum
SELECT COUNT(*) AS total_rows FROM "mutual_fund_aum";

-- Preview records: mutual_fund_aum
SELECT * FROM "mutual_fund_aum" LIMIT 10;

-- Row count: mutual_fund_nav
SELECT COUNT(*) AS total_rows FROM "mutual_fund_nav";

-- Preview records: mutual_fund_nav
SELECT * FROM "mutual_fund_nav" LIMIT 10;

-- Row count: nippon_large_cap_nav
SELECT COUNT(*) AS total_rows FROM "nippon_large_cap_nav";

-- Preview records: nippon_large_cap_nav
SELECT * FROM "nippon_large_cap_nav" LIMIT 10;

-- Row count: sbi_bluechip_nav
SELECT COUNT(*) AS total_rows FROM "sbi_bluechip_nav";

-- Preview records: sbi_bluechip_nav
SELECT * FROM "sbi_bluechip_nav" LIMIT 10;

-- Row count: sip_inflows
SELECT COUNT(*) AS total_rows FROM "sip_inflows";

-- Preview records: sip_inflows
SELECT * FROM "sip_inflows" LIMIT 10;
