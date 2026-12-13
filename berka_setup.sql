-- Berka bank dataset setup (real, anonymised Czech bank data, 1993-1998)
-- Source: https://github.com/jlacko/berka-dataset (PKDD'99 Discovery Challenge)
-- Run from the project folder:  .read berka_setup.sql

DROP TABLE IF EXISTS district;
DROP TABLE IF EXISTS account;
DROP TABLE IF EXISTS client;
DROP TABLE IF EXISTS disp;
DROP TABLE IF EXISTS loan;
DROP TABLE IF EXISTS card;
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS trans;

CREATE TABLE district (district_id INTEGER PRIMARY KEY, district_name TEXT, region TEXT, inhabitants INTEGER, municipalities_lt_499 INTEGER, municipalities_500_1999 INTEGER, municipalities_2000_9999 INTEGER, municipalities_gt_10000 INTEGER, cities INTEGER, urban_ratio REAL, avg_salary INTEGER, unemployment_95 REAL, unemployment_96 REAL, entrepreneurs_per_1000 INTEGER, crimes_95 INTEGER, crimes_96 INTEGER);
CREATE TABLE account (account_id INTEGER PRIMARY KEY, district_id INTEGER, frequency TEXT, date TEXT);
CREATE TABLE client (client_id INTEGER PRIMARY KEY, birth_number TEXT, district_id INTEGER);
CREATE TABLE disp (disp_id INTEGER PRIMARY KEY, client_id INTEGER, account_id INTEGER, type TEXT);
CREATE TABLE loan (loan_id INTEGER PRIMARY KEY, account_id INTEGER, date TEXT, amount REAL, duration INTEGER, payments REAL, status TEXT);
CREATE TABLE card (card_id INTEGER PRIMARY KEY, disp_id INTEGER, type TEXT, issued TEXT);
CREATE TABLE orders (order_id INTEGER PRIMARY KEY, account_id INTEGER, bank_to TEXT, account_to TEXT, amount REAL, k_symbol TEXT);
CREATE TABLE trans (trans_id INTEGER PRIMARY KEY, account_id INTEGER, date TEXT, type TEXT, operation TEXT, amount REAL, balance REAL, k_symbol TEXT, bank TEXT, account TEXT);

.mode csv
.separator ";"

.import --skip 1 ../berka-dataset/district.asc district
.import --skip 1 ../berka-dataset/account.asc account
.import --skip 1 ../berka-dataset/client.asc client
.import --skip 1 ../berka-dataset/disp.asc disp
.import --skip 1 ../berka-dataset/loan.asc loan
.import --skip 1 ../berka-dataset/card.asc card
.import --skip 1 ../berka-dataset/order.asc orders
.import --skip 1 ../berka-dataset/trans.asc trans

.headers on
.mode column

-- Check 1: row counts
SELECT 'district' AS tbl, COUNT(*) AS n FROM district
UNION ALL SELECT 'account', COUNT(*) FROM account
UNION ALL SELECT 'client', COUNT(*) FROM client
UNION ALL SELECT 'disp', COUNT(*) FROM disp
UNION ALL SELECT 'loan', COUNT(*) FROM loan
UNION ALL SELECT 'card', COUNT(*) FROM card
UNION ALL SELECT 'orders', COUNT(*) FROM orders
UNION ALL SELECT 'trans', COUNT(*) FROM trans;

-- Check 2: loan statuses (should be only A, B, C, D)
SELECT status, COUNT(*) AS loans FROM loan GROUP BY status ORDER BY status;