-- Export one row per loan, with region and flags, for Power BI
.headers on
.mode csv
.output loans_for_powerbi.csv
SELECT lo.loan_id, lo.account_id, di.region, di.district_name, '19' || substr(lo.date,1,2) || '-' || substr(lo.date,3,2) || '-' || substr(lo.date,5,2) AS loan_date, lo.amount, lo.duration, lo.payments, lo.status, CASE lo.status WHEN 'A' THEN 'A: paid off' WHEN 'B' THEN 'B: finished unpaid' WHEN 'C' THEN 'C: running OK' ELSE 'D: running in debt' END AS status_label, CASE WHEN lo.status IN ('B','D') THEN 1 ELSE 0 END AS is_bad, CASE WHEN lo.amount < 50000 THEN '1: under 50k' WHEN lo.amount < 100000 THEN '2: 50k-100k' WHEN lo.amount < 200000 THEN '3: 100k-200k' ELSE '4: 200k and over' END AS size_band FROM loan lo JOIN account ac ON lo.account_id = ac.account_id JOIN district di ON ac.district_id = di.district_id ORDER BY lo.loan_id;
.output stdout
.mode column