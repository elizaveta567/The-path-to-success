Найдите клиентов, у которых каждый заказ дороже средней суммы заказа по всей таблице orders.

У клиента должен быть хотя бы один заказ. Если сумма хотя бы одного его заказа неизвестна (NULL), такого клиента не включайте. 
Для общей средней учитывайте все заказы с известной суммой: AVG(amount) пропускает NULL.

Выведите customer_id и customer_name. Отсортируйте по customer_id. Сумма, равная средней, не подходит: нужна строго большая.


with df as (
    select c.customer_id, c.customer_name, o.amount,
    avg(o.amount) over() as total_average
    from orders o join customers c on o.customer_id=c.customer_id
)
select d.customer_id, d.customer_name
from df d
group by d.customer_id, d.customer_name
having max(case when d.amount is null then 1 else 0)!=1
and sum(case when d.amount>d.total_average then 1 else 0 end)=count(*)



select c.customer_id, c.customer_name
from orders o join customers c on o.customer_id=c.customer_id
group by c.customer_id, c.customer_name
having count(*)=count(o.amount) and min(o.amount)>(select avg(amount) from orders)




