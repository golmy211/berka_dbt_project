with source as (
    select 
        trans_id,
        account_id,
        cast(strptime(cast(date as varchar),'%y%m%d') as date) as transaction_date,
        case 
            when _type = 'PRIJEM' then 'credit'
            when _type = 'VYDAJ' then 'debit'
            else 'cash_withdrawal'
            end as transaction_type,
        case 
            when operation = 'VKLAD' then 'cash_deposit'
            when operation = 'VYBER' then 'cash_withdrawal'
            when operation = 'PREVOD NA UCET' then 'outgoing_bank_transfer'
            when operation = 'PREVOD Z UCTU' then 'incoming_bank_transfer'
            when operation = 'VYBER KARTOU' then 'card_withdrawal'
            else 'not_applicable'
            end as transaction_mode,
        amount as transaction_amount,
        balance as balance_after_transaction,
        case 
            when k_symbol = 'UROK' then 'interest_credited'
            when k_symbol = 'SANKC. UROK' then 'penalty_interest'
            when k_symbol = 'DUCHOD' then 'old_age_pension'
            when k_symbol = 'SLUZBY' then 'statement_fee'
            when k_symbol = 'POJISTNE' then 'insurance_payment'
            when k_symbol = 'UVER' then 'loan_payment'
            when k_symbol = 'SIPO' then 'household_payment'
            else nullif(trim(k_symbol), '')
            end as transaction_characterization,
        bank as partner_bank,
        account as partner_account
    from {{ source('berka', 'trans') }}
)
select * from source