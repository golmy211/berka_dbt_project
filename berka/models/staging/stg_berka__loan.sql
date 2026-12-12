with source as (
    select 
        loan_id,
        account_id,
        cast(strptime(cast(date as varchar),'%y%m%d') as date) as granted_loan_date,
        amount as loan_amount,
        cast(duration as int) as loan_duration_months,
        payments as monthly_payments,
        status as loan_status
    from {{ source('berka', 'loan') }}
)

select * from source 
