SQL · План с нулевым фактом

Соединения и гранулярность

Дано

Все строки учебного набора доступны в SQL подготовки ниже. В таблице orders поле amount — сумма заказа до возвратов. Возвраты учитывай только там, где это указано. Неизвестные значения — NULL. В запросе используй полные имена таблиц из схемы.

Схема данных
pg_temp.practice_day_15_customers
Клиенты · одна строка на клиента
Поле	Тип / ограничения

customer_id
PK
Идентификатор клиента
	INTEGER
NOT NULL


city
Город клиента
	TEXT
NULL допустим


signup_date
Дата регистрации
	DATE
NOT NULL


channel
Канал привлечения
	TEXT
NOT NULL
pg_temp.practice_day_15_orders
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
pg_temp.practice_day_15_targets
План · одна строка на город
Поле	Тип / ограничения

city
PK
Город, для которого задан план
	TEXT
NOT NULL


target
План выручки
	NUMERIC(12,2)
NOT NULL
1 → 0…N
customers.customer_id ↔ orders.customer_id

У клиента может быть несколько заказов.

1 → 0…N
targets.city ↔ customers.city

Город плана сопоставляется с городом клиента; не все города есть в плане.

PK — первичный ключ; NOT NULL — обязательное поле. Связи показывают правила сопоставления; FOREIGN KEY в учебном DDL не объявлены.

Задание

Для каждого города из targets покажи target и completed-выручку. При отсутствии продаж выведи 0.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_15_customers;

CREATE TEMP TABLE practice_day_15_customers (
    customer_id INTEGER PRIMARY KEY,
    city TEXT,
    signup_date DATE NOT NULL,
    channel TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_15_customers (customer_id, city, signup_date, channel) VALUES
    (1, 'Москва', '2026-01-01', 'organic'),
    (2, 'Казань', '2026-01-02', 'ads'),
    (3, 'Москва', '2026-01-03', 'organic'),
    (4, 'Омск', '2026-01-04', 'referral'),
    (5, 'Казань', '2026-01-05', 'ads'),
    (6, NULL, '2026-01-06', 'organic'),
    (7, 'Москва', '2026-01-07', 'ads'),
    (8, 'Пермь', '2026-01-08', 'referral');

DROP TABLE IF EXISTS pg_temp.practice_day_15_orders;

CREATE TEMP TABLE practice_day_15_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    ordered_at TIMESTAMP NOT NULL,
    status TEXT NOT NULL,
    amount NUMERIC(12,2)
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_15_orders (order_id, customer_id, ordered_at, status, amount) VALUES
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

DROP TABLE IF EXISTS pg_temp.practice_day_15_targets;

CREATE TEMP TABLE practice_day_15_targets (
    city TEXT PRIMARY KEY,
    target NUMERIC(12,2) NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_15_targets (city, target) VALUES
    ('Москва', 900),
    ('Казань', 800),
    ('Пермь', 100);

COMMIT;

SELECT * FROM pg_temp.practice_day_15_customers;

SELECT * FROM pg_temp.practice_day_15_orders;

SELECT * FROM pg_temp.practice_day_15_targets;




select t.city, t.target, coalesce(sum(o.amount),0) as total
from pg_temp.practice_day_15_targets t left join
pg_temp.practice_day_15_customers c on t.city=c.city
left join pg_temp.practice_day_15_orders o
on o.customer_id=c.customer_id and o.status='completed'
group by t.city, t.target