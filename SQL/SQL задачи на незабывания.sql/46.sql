Покажите клиентов, у которых сумма заказов за каждый квартал 2024 года превышает 5000.


with df as (
    select customer_id, extract(quarter from order_date) as quarter, sum(amount) as total
    from orders
    where extract(year from order_date)=2024
    group by customer_id, extract(quarter from order_date)
    having sum(amount)>5000
)
select c.customer_id, c.customer_name
from df join customers c on df.customer_id=c.customer_id
group by c.customer_id, c.customer_name
having count(df.quarter)=4