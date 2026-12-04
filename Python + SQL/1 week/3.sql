SQL · Клиенты без завершённых заказов

Дано

pg_temp.practice_day_3_customers(customer_id) и pg_temp.practice_day_3_orders(order_id, customer_id, status). У одного клиента может быть несколько заказов.

Схема данных
pg_temp.practice_day_3_customers
Клиенты · одна строка на клиента
Поле	Тип / ограничения

customer_id
PK
Идентификатор клиента
	INTEGER
NOT NULL
1 → 0…N
Связь по customer_id

У одного клиента может быть несколько заказов или ни одного.

pg_temp.practice_day_3_orders
Заказы клиентов · одна строка на заказ
Поле	Тип / ограничения

order_id
PK
Идентификатор заказа
	INTEGER
NOT NULL


customer_id
Идентификатор клиента
	INTEGER
NOT NULL


status
Статус заказа
	TEXT
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Выведи ID клиентов, у которых нет ни одного заказа со статусом completed. Включи клиентов, у которых заказов вообще нет. Каждый ID выведи один раз, по возрастанию.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебные данные для дня 3.
-- Выполни весь скрипт, затем решай задачу в этом же подключении.
-- Повторный запуск восстановит исходные данные этого дня.
BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_3_orders;
DROP TABLE IF EXISTS pg_temp.practice_day_3_customers;

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_3_customers (
    customer_id INTEGER PRIMARY KEY
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_3_customers (customer_id) VALUES
    (1),
    (2),
    (3),
    (4);

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_3_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    status TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_3_orders (order_id, customer_id, status) VALUES
    (1, 1, 'completed'),
    (2, 1, 'cancelled'),
    (3, 2, 'cancelled'),
    (4, 3, 'completed');

COMMIT;

-- Посмотри исходные строки перед решением.
SELECT * FROM pg_temp.practice_day_3_customers ORDER BY customer_id;
SELECT * FROM pg_temp.practice_day_3_orders ORDER BY order_id;


select c.customer_id
from pg_temp.practice_day_3_customers c left join pg_temp.practice_day_3_orders o on c.customer_id=o.customer_id
group by c.customer_id
having sum(case when o.status='completed' then 1 else 0 end)=0