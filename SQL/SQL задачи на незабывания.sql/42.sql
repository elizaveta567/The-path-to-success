Покажите клиентов, у которых максимальная сумма заказа за месяц превышает 10000, и их заказы.


with df as (
    select customer_id, date_trunc('month', order_date) as month, max(amount) as mx_order
    from orders
    group by customer_id, date_trunc('month', order_date)
    having max(amount)>10000
)
select c.customer_name, o.order_id, o.order_date, o.amount
from orders o join customers c on o.customer_id=c.customer_id
join df on df.customer_id=o.customer_id and date_trunc('month',o.order_date)=df.month