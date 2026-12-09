-- Practice 1: total spending per customer
-- Question: how much has each customer spent?

CREATE TABLE transactions (id INTEGER PRIMARY KEY, customer TEXT, amount REAL, category TEXT, tx_date TEXT);

INSERT INTO transactions (customer, amount, category, tx_date) VALUES ('Thabo', 250.00, 'Groceries', '2026-12-01');
INSERT INTO transactions (customer, amount, category, tx_date) VALUES ('Lerato', 1200.50, 'Rent', '2026-12-01');
INSERT INTO transactions (customer, amount, category, tx_date) VALUES ('Thabo', 89.99, 'Fuel', '2026-12-02');

SELECT customer, SUM(amount) FROM transactions GROUP BY customer;