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

## Project: Loan risk in a real Czech bank dataset (Berka)

**Question:** Which regions have the most "bad" loans, and how far can we trust that?

**Data:** The Berka dataset (PKDD'99 Discovery Challenge), real anonymised data from a Czech bank, 1993-1998: 8 linked tables, 682 loans and about 1.06 million transactions. Source: https://github.com/jlacko/berka-dataset (not copied here because of file size).

**Method:** I defined typed tables in SQLite, imported the semicolon-separated files, checked row counts against the documentation, then joined `loan`, `account` and `district` to get the region of every loan. A loan counts as "bad" if its status is B (finished, unpaid) or D (running, in debt).

**Findings:**
- 76 of 682 loans (about 11%) are bad.
- West Bohemia (15.8%), north Moravia (15.4%) and south Bohemia (15.0%) are highest; north Bohemia is lowest at 1.6% (1 bad loan out of 61).
- Each region has only 57 to 129 loans, so two fewer bad loans would move west Bohemia from 15.8% to 12.3%. The regional differences are weak evidence.
- Loans in debt (status D) are much larger on average than finished, paid loans (status A), so loan size may matter more than region.

**Limits:** Status B and D mix finished and still-running loans, the data is old, and these are patterns, not causes.

**Reproduce:** clone the dataset next to this project, open SQLite and run `.read berka_setup.sql`, then `berka_queries.sql`.

**Next steps:** look at transaction behaviour before loans go bad, using the 1 million row `trans` table.

### Update: what predicts bad loans?

I tested loan size and loan length against the bad-loan rate (status B or D).

- **Loan size is the clearest warning sign.** The bad-loan rate rises from 4.0% for loans under 50k (126 loans) to 18.9% for loans of 200k and over (185 loans), against about 11% overall.
- **Loan length shows little signal.** The rate stays between 8% and 12% from 12 to 60 months.
- **The pattern survives a stricter test.** Looking only at finished loans (status A paid, B unpaid), 19.0% of loans of 100k and over were unpaid (15 of 79), against 10.3% of smaller loans (16 of 155).

**Caution:** most bad loans in the largest band (28 of 35) are still-running loans in debt, and this shows an association, not a cause. Amounts are in the dataset's own currency units. Queries are in `berka_queries.sql` (Q4 to Q6).

### Dashboard

Built in Power BI from `loans_for_powerbi.csv` (exported with `berka_export.sql`). The file is `berka_loan_dashboard.pbix`.

![Berka loan risk dashboard](Dashboard.png)

### Related project

[Loan early-warning: a business analysis case](https://github.com/WarmHigh01/loan-early-warning) turns the loan-size finding above into requirements, user stories and process diagrams for a fictional bank.

### Related project

[Loan early-warning app](https://github.com/WarmHigh01/loan-early-warning-app) turns the loan-size and account-behaviour findings from this analysis into a working Python and Flask app with automated tests.