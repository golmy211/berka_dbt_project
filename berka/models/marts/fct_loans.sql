with loan as (
    select * 
    from {{ ref('int_berka__loan') }}
),
behavior as (
    select * 
    from {{ ref('int_account_behavior_pre_loan') }}
)

select 
    l.loan_id,
    l.account_id,
    l.district_id,
    l.granted_loan_date,
    l.loan_duration_months,
    l.is_defaulted,
    l.loan_status,
    l.monthly_payments,
    l.loan_amount,
    l.defaulted_loan_amount,
    l.loan_size_tier,
    b.account_tenure_days,
    b.trans_count_all,
    b.trans_count_6m,
    b.total_credit_6m,
    b.total_debit_6m,
    b.net_cashflow_6m,
    b.cash_withdrawal_6m,
    b.avg_balance_6m,
    b.min_balance_6m,
    b.negative_balance_trans_count,
    b.cash_withdrawal_6m_rate,
    b.balance_before_loan
from loan l
left join behavior b using(loan_id)