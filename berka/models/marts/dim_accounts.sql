with accounts as (
    select * 
    from {{ ref('stg_berka__account') }}
)

select 
    account_id,
    district_id,
    statement_frequency, 
    account_created_date,
    date_part('year',account_created_date) as account_created_year 
from accounts 
