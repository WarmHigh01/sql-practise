-- Practice 1: total spending per customer
-- Question: how much has each customer spent?

CREATE TABLE transactions (id INTEGER PRIMARY KEY, customer TEXT, amount REAL, category TEXT, tx_date TEXT);

INSERT INTO transactions (customer, amount, category, tx_date) VALUES ('Thabo', 250.00, 'Groceries', '2026-12-01');
INSERT INTO transactions (customer, amount, category, tx_date) VALUES ('Lerato', 1200.50, 'Rent', '2026-12-01');
INSERT INTO transactions (customer, amount, category, tx_date) VALUES ('Thabo', 89.99, 'Fuel', '2026-12-02');

SELECT customer, SUM(amount) FROM transactions GROUP BY customer;

-- Practice 2: bank transactions dataset (60 rows, transactions.csv)

CREATE TABLE bank_tx (tx_id INTEGER PRIMARY KEY, customer TEXT, tx_date TEXT, category TEXT, amount REAL, channel TEXT);
.import --csv --skip 1 transactions.csv bank_tx

-- Q1: spending by category
SELECT category, SUM(amount) AS total FROM bank_tx GROUP BY category ORDER BY total DESC;

-- Q2: top 3 customers
SELECT customer, SUM(amount) AS total FROM bank_tx GROUP BY customer ORDER BY total DESC LIMIT 3;

-- Q3: unusual transactions over 10000
SELECT * FROM bank_tx WHERE amount > 10000 ORDER BY amount DESC;

-- Q4: customer average vs biggest purchase
SELECT customer, COUNT(*) AS n, ROUND(AVG(amount),2) AS avg_amount, MAX(amount) AS biggest FROM bank_tx GROUP BY customer ORDER BY biggest DESC;

-- Q5: what happened on 3 December
SELECT * FROM bank_tx WHERE tx_date = '2026-12-03' ORDER BY amount DESC;