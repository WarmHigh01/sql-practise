.headers on
.mode csv
.output berka_loan.csv
SELECT * FROM loan;
.output berka_account.csv
SELECT * FROM account;
.output berka_district.csv
SELECT * FROM district;
.output stdout
.mode column