# Berka Bank Analytics (dbt + DuckDB)

One-line summary: an analytics engineering project that models the Berka
Czech bank dataset to answer credit-risk and account-activity questions.

## Business questions
1. **Credit risk:** which loan segments (loan amount, account age at loan
   date, district unemployment rate) have the highest default rate?
2. **Account activity:** how do active accounts and net cash flow evolve
   month over month?

## Dataset
- Source: Berka (PKDD'99) via CTU Relational Dataset Repository
- Scope: 4 of 8 tables (account, trans, loan, district), ~1.06M transactions
- Limitation: 1990s Czech bank data, used as a public stand-in for
  fintech data; not an e-wallet dataset

## Architecture
raw (load script, outside dbt) -> staging -> marts
- Ingestion: `duckdb/load_raw.sql` loads CSVs into `berka_raw.duckdb`
- Transformation: dbt reads `raw` via sources, builds staging and marts

## Metric definitions
| Metric | Definition |
|---|---|
| default_rate | (draft) loans with status B or D / all loans |
| active_accounts | (to define) |
| net_inflow | (to define) |