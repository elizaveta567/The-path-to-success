Найдите заказы, где сумма заказа выше средней суммы заказов за предыдущие 3 месяца.

with df as (
    select date_trunc('month', order_date) as date, sum(amount) as total_sum, count(*) as total_cnt
    from orders
    group by date_trunc('month', order_date)
),
df_1 as (
    select o.order_id, o.order_date, o.amount, sum(df.total_sum)/sum(df.total_cnt) as average
    from orders o
    join df on df.date>= date_trunc('month', o.order_date)-interval '3 month'
    and df.date<date_trunc('month', o.order_date)
    group by o.order_id, o.order_date, o.amount
)
select order_id, order_date, amount
from df_1
where amount>average



