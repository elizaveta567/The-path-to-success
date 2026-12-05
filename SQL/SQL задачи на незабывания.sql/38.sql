Покажите клиентов, у которых есть заказы в каждом
месяце 2024 года, и их общее количество заказов.


with df as (
    select customer_id, count(*) as cnt
    from orders
    where extract(year from order_date)=2024
    group by customer_id
    having count(distinct extract(month from order_date))=12
)
select c.customer_name, df.cnt
from df join customers c on df.customer_id=c.customer_id
