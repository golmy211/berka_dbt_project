with loan as (
    select *
    from {{ ref('stg_berka__loan') }}
),
accounts as (
    select * 
    from {{ ref('stg_berka__account') }}
),
loan_accounts as (
    select 
        l.loan_id,
        l.account_id,
        a.district_id,
        a.statement_frequency,
        a.account_created_date,
        l.granted_loan_date,
        l.loan_amount,
        l.loan_duration_months,
        l.monthly_payments,
        l.loan_status,
        l.loan_status in ('B', 'D') as is_defaulted,
        case when l.loan_status in ('B', 'D') then l.loan_amount else 0 end as defaulted_loan_amount,
        case 
            when l.loan_amount < 60000 then 'Small'
            when l.loan_amount between 60000 and 200000 then 'Medium'
            else 'Large'
            end as loan_size_tier
    from loan l
    join accounts a using(account_id)
)
select * 
from loan_accounts
