with source as (
    select 
        account_id,
        district_id,
        case 
            when frequency = 'POPLATEK MESICNE' then 'monthly'
            when frequency = 'POPLATEK TYDNE' then 'weekly'
            when frequency = 'POPLATEK PO OBRATU' then 'after_transaction'
        end as statement_frequency,
        cast(strptime(cast(date as varchar),'%y%m%d') as date) as account_created_date
    from {{ source('berka', 'account') }}
)

select * from source 