with table_withmax as(
select date(day) as dt, transaction_id, amount,
max(amount) over(partition by date(day) order by date(day)) as mx
from Transactions
order by date(day))

select transaction_id
from table_withmax
where amount=mx
order by transaction_id asc;