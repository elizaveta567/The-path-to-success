Найдите заказы, где сумма заказа выше суммы всех предыдущих заказов клиента в том же году.


with df as (
    select o1.order_id, o1.customer_id, o1.order_date, o1.amount, sum(o2.amount) as total_sum
    from orders o1 join orders o2 on
    o1.customer_id=o2.customer_id and o1.order_date>o2.order_date and date_trunc('year',o1.order_date)=date_trunc('year',o2.order_date)
    group by o1.order_id, o1.customer_id, o1.order_date, o1.amount
)
select c.customer_name,df.order_id, df.order_date, df.amount
from df join customers c on df.customer_id=c.customer_id
where df.amount>df.total_sum