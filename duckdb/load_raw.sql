create schema if not exists raw;
create or replace table raw.account as select * from read_csv('../duckdb/data/account.csv',header = true, normalize_names = true);
create or replace table raw.trans as select * from read_csv('../duckdb/data/trans.csv', header = true, normalize_names = true);
create or replace table raw.loan as select * from read_csv('../duckdb/data/loan.csv', header = true, normalize_names = true);
create or replace table raw.district as select * from read_csv('../duckdb/data/district.csv', header = true, normalize_names = true);