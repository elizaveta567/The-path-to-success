SQL · Заказы выше общего среднего

Подзапросы и множества

Дано

Все строки учебного набора доступны в SQL подготовки ниже. В таблице orders поле amount — сумма заказа до возвратов. Возвраты учитывай только там, где это указано. Неизвестные значения — NULL. В запросе используй полные имена таблиц из схемы.

Схема данных
pg_temp.practice_day_12_orders
Заказы · одна строка на заказ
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


ordered_at
Время заказа
	TIMESTAMP
NOT NULL


status
completed / cancelled / returned / pending
	TEXT
NOT NULL


amount
Сумма заказа до возвратов
	NUMERIC(12,2)
NULL допустим

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Найди completed-заказы с amount строго выше среднего amount всех completed. Верни order_id, amount.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_12_orders;

CREATE TEMP TABLE practice_day_12_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    ordered_at TIMESTAMP NOT NULL,
    status TEXT NOT NULL,
    amount NUMERIC(12,2)
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_12_orders (order_id, customer_id, ordered_at, status, amount) VALUES
    (101, 1, '2026-01-01 10:00', 'completed', 100),
    (102, 1, '2026-01-03 10:00', 'completed', 200),
    (103, 1, '2026-01-03 11:00', 'cancelled', 300),
    (104, 2, '2026-01-02 11:00', 'completed', 50),
    (105, 2, '2026-01-10 12:00', 'completed', 150),
    (106, 3, '2026-01-03 12:00', 'completed', 200),
    (107, 3, '2026-01-08 12:00', 'completed', 200),
    (108, 3, '2026-01-15 12:00', 'returned', 100),
    (109, 4, '2026-01-05 13:00', 'cancelled', 80),
    (110, 4, '2026-01-20 14:00', 'completed', 400),
    (111, 5, '2026-01-05 14:00', 'completed', 0),
    (112, 5, '2026-01-09 10:00', 'completed', 120),
    (113, 5, '2026-01-09 11:00', 'completed', 120),
    (114, 6, '2026-01-06 14:00', 'pending', NULL),
    (115, 6, '2026-01-12 15:00', 'completed', 90),
    (116, 7, '2026-01-07 15:00', 'cancelled', 70),
    (117, 1, '2026-01-21 09:00', 'completed', 100),
    (118, 2, '2026-01-25 09:00', 'completed', 300),
    (119, 4, '2026-01-25 10:00', 'completed', 50),
    (120, 7, '2026-01-30 11:00', 'completed', 80);

COMMIT;

SELECT * FROM pg_temp.practice_day_12_orders;


with df_average as (
	select avg(amount) as average_amount
	from pg_temp.practice_day_12_orders
	where status='completed'
)
select order_id, amount
from pg_temp.practice_day_12_orders
where status='completed' and amount > (select average_amount from df_average)