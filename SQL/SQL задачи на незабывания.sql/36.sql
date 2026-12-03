Найдите заказы, сделанные в последний день месяца, и выведите их сумму и клиента.


select o.order_id, c.customer_name, o.order_date, o.amount
from orders o join customers c on o.customer_id=c.customer_id
where o.order_date = (date_trunc('month',o.order_date) + INTERVAL '1 month' - INTERVAL '1 day')::date
