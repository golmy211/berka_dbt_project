with transactions as (
    select * 
    from {{ ref('stg_berka__trans') }}
),
accounts as (
    select * 
    from {{ ref('stg_berka__account') }}
),
loan as (
    select * 
    from {{ ref('stg_berka__loan') }}
),
account_trans as (
    select 
        l.loan_id,
        t.trans_id,
        l.granted_loan_date,
        t.transaction_date,
        a.account_created_date,
        t.transaction_type,
        t.transaction_amount,
        t.balance_after_transaction,
        t.transaction_mode,
        t.transaction_date >= {{dbt.dateadd('month', -6, 'l.granted_loan_date')}} as is_last_6m
    from loan l 
    join accounts a using (account_id)
    left join transactions t 
    on t.account_id = l.account_id 
    and t.transaction_date < l.granted_loan_date
),
behavior as (
    select 
        loan_id,
       {{ dbt.datediff('any_value(account_created_date)', 'any_value(granted_loan_date)', 'day') }} as account_tenure_days,
        count(trans_id) as trans_count_all,
        count(trans_id) filter (where is_last_6m) as trans_count_6m,
        coalesce(round(sum(transaction_amount) filter (where transaction_type = 'credit' and is_last_6m),2),0)as total_credit_6m,
        coalesce(round(sum(transaction_amount) filter (where transaction_type = 'debit' and is_last_6m),2),0) as total_debit_6m,
        coalesce(round(sum(transaction_amount) filter (where transaction_type = 'debit' and transaction_mode= 'cash_withdrawal' and is_last_6m),2),0) as cash_withdrawal_6m,
        round(avg(balance_after_transaction) filter (where is_last_6m),2) as avg_balance_6m,
        round(min(balance_after_transaction) filter (where is_last_6m),2) as min_balance_6m,
        count(trans_id) filter (where balance_after_transaction < 0) as negative_balance_trans_count
    from account_trans 
    group by loan_id
), 
last_balance_ranked as (
    select 
        loan_id,
        balance_after_transaction as balance_before_loan
    from account_trans
    qualify row_number()over(
        partition by loan_id
        order by transaction_date desc, trans_id desc
    ) = 1
)

select 
    b.loan_id,
    b.account_tenure_days,
    b.trans_count_all,
    b.trans_count_6m,
    b.total_credit_6m,
    b.total_debit_6m,
    round(b.total_credit_6m - b.total_debit_6m,2) as net_cashflow_6m,
    b.cash_withdrawal_6m,
    b.avg_balance_6m,
    b.min_balance_6m,
    b.negative_balance_trans_count,
    round({{ dbt_utils.safe_divide('b.cash_withdrawal_6m', 'b.total_debit_6m') }},2)as cash_withdrawal_6m_rate,
    l.balance_before_loan
from behavior b 
join last_balance_ranked l using(loan_id)
