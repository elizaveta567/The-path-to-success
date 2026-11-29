Выведите клиентов и их заказы, добавив
столбец с количеством заказов клиента за тот же месяц.


select c.customer_name,
       o.order_id,
       o.order_date,
       o.amount,
       count(*)over(partition by c.customer_id, date_trunc('month', o.order_date)) as cnt_month
from orders o join customers c on o.customer_id=c.customer_id