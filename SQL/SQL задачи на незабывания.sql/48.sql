Найдите заказы, где сумма заказа составляет менее 5% от общей суммы заказов клиента.

with df as (
    select c.customer_name, o.order_id, o.order_date, o.amount, sum(o.amount)over(partition by c.customer_id) as total_amount
    from orders o join customers c on o.customer_id=c.customer_id
)
select df.customer_name, df.order_id, df.order_date, df.amount
from df
where df.amount<df.total_amount*0.05