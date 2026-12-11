# SQL Practice

My SQL practice queries, built while learning data analysis.

Tools: SQLite, Git, GitHub

## Project: Spotting unusual bank transactions

**Question:** Which customers or transactions look unusual in a set of 60 bank transactions (Oct–Dec 2026)?

**Data:** `transactions.csv`, a made-up dataset of 60 transactions across 8 customers, with category, amount and channel.

**Method:** I imported the data into SQLite, checked column types, then used SQL (GROUP BY, SUM, AVG, MAX, filtering) to compare each customer's biggest purchase with their normal spending.

**Findings:**
- Three transactions stood out: a R35 200 jewellery purchase (Pieter), R21 450 electronics (Naledi) and R18 999 electronics (Sipho).
- Each was many times larger than that customer's usual spending.
- Naledi and Sipho made their large electronics purchases on the same day (3 Dec 2026).
- Large rent payments were expected and not flagged.

**Lesson:** The first import stored `amount` as text, which made a filter return every row. I fixed it by defining the column types before importing.

**Next step:** repeat this analysis in Power BI.