-- Berka project: loan risk analysis
-- Run after: .read berka_setup.sql

-- Q1: loans and average loan size by region (JOIN loan -> account -> district)
SELECT di.region, COUNT(*) AS loans, ROUND(AVG(lo.amount)) AS avg_loan FROM loan lo JOIN account ac ON lo.account_id = ac.account_id JOIN district di ON ac.district_id = di.district_id GROUP BY di.region ORDER BY loans DESC;

-- Q2: share of bad loans (status B or D) by region
SELECT di.region, COUNT(*) AS loans, SUM(CASE WHEN lo.status IN ('B','D') THEN 1 ELSE 0 END) AS bad, ROUND(100.0 * SUM(CASE WHEN lo.status IN ('B','D') THEN 1 ELSE 0 END) / COUNT(*), 1) AS bad_pct FROM loan lo JOIN account ac ON lo.account_id = ac.account_id JOIN district di ON ac.district_id = di.district_id GROUP BY di.region ORDER BY bad_pct DESC;

-- Q3: average loan size by loan status
SELECT status, COUNT(*) AS loans, ROUND(AVG(amount)) AS avg_loan FROM loan GROUP BY status ORDER BY status;

-- Q4: bad-loan rate by loan size band
SELECT CASE WHEN amount < 50000 THEN '1: under 50k' WHEN amount < 100000 THEN '2: 50k-100k' WHEN amount < 200000 THEN '3: 100k-200k' ELSE '4: 200k and over' END AS size_band, COUNT(*) AS loans, SUM(CASE WHEN status IN ('B','D') THEN 1 ELSE 0 END) AS bad, ROUND(100.0 * SUM(CASE WHEN status IN ('B','D') THEN 1 ELSE 0 END) / COUNT(*), 1) AS bad_pct FROM loan GROUP BY size_band ORDER BY size_band;

-- Q5: bad-loan rate by loan duration (months)
SELECT duration, COUNT(*) AS loans, SUM(CASE WHEN status IN ('B','D') THEN 1 ELSE 0 END) AS bad, ROUND(100.0 * SUM(CASE WHEN status IN ('B','D') THEN 1 ELSE 0 END) / COUNT(*), 1) AS bad_pct FROM loan GROUP BY duration ORDER BY duration;

-- Q6: robustness check, finished loans only (A = paid, B = unpaid)
SELECT CASE WHEN amount < 100000 THEN 'under 100k' ELSE '100k and over' END AS size_group, COUNT(*) AS finished_loans, SUM(CASE WHEN status = 'B' THEN 1 ELSE 0 END) AS unpaid, ROUND(100.0 * SUM(CASE WHEN status = 'B' THEN 1 ELSE 0 END) / COUNT(*), 1) AS unpaid_pct FROM loan WHERE status IN ('A','B') GROUP BY size_group;