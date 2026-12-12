{% docs loan_status %}

| source code | definition                                             |
| ----------- | ------------------------------------------------------ |
| A           | The contract ended, no problem                         |
| B           | The contract ended, unpaid loan                        |
| C           | The contract is running, so far it's ok                |
| D           | The contract is running, the customer is still in debt |

{% enddocs %}

{% docs transaction_type %}

Direction of the transaction, translated from the Czech source codes.
`transaction_amount` is always positive, so the sign of a cash flow comes
from this column.

| source code | Value           | Definition                       |
| ----------- | --------------- | -------------------------------- |
| PRIJEM      | credit          | Money into the account           |
| VYDAJ       | debit           | Money out of the account         |
| VYBER       | cash_withdrawal | Withdraw cash out of the account |

{% enddocs %}

{% docs transaction_characterization %}

Purpose of the transaction, translated from the Czech source codes.
Null when the transaction has no specific purpose.
Blank source values are treated as null.

| Source code | Value             | Definition                                     |
| ----------- | ----------------- | ---------------------------------------------- |
| UROK        | interest_credited | Interested credited to the account             |
| SANKC. UROK | penalty_interest  | Penalty interest charged on a negative balance |
| UVER        | loan_payment      | Payment on a loan                              |
| SIPO        | household_payment | Household payment                              |
| DUCHOD      | old_age_pension   | Old-age pension received                       |
| SLUZBY      | statement_fee     | Fee for account statements                     |
| POJISTNE    | insurance_payment | Insurance payment                              |

{% enddocs %}

{% docs transaction_mode %}

| Source code    | Value                  | Definition                          |
| -------------- | ---------------------- | ----------------------------------- |
| VKLAD          | cash_deposit           | Cash paid into the account          |
| VYBER          | cash_withdrawal        | Cash withdrawn at a branch          |
| VYBER KARTOU   | card_withdrawal        | Cash withdrawn with a card          |
| PREVOD NA UCET | outgoing_bank_transfer | Transfer sent to another bank       |
| REVOD Z UCTU   | incoming_bank_transfer | Transfer received from another bank |

{% enddocs %}
