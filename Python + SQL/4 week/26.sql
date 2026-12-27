SQL · Статусы в одной строке

Агрегации и метрики

Бизнес-задача

Оператору нужны два числа в карточке клиента — сколько заказов тот завершил и сколько отменил. Если клиент пока только ждёт свой заказ, карточка всё равно должна показывать оба счётчика.

Дано

В orders каждая строка — один заказ. Клиент может оформить заказы с разными статусами.

Схема данных
pg_temp.practice_day_26_orders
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

В запросе используй полное имя таблицы из схемы. PK (Primary Key) — первичный ключ. NOT NULL — обязательное поле.

Задание

Для каждого customer_id из orders выведи два счётчика. Если заказов с нужным статусом нет, поставь 0. Сохрани клиента, даже если оба счётчика нулевые. Отсортируй по customer_id.

completed — число завершённых заказов клиента (статус completed).
cancelled — число отменённых заказов клиента (статус cancelled).

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_26_orders;

CREATE TEMP TABLE practice_day_26_orders (
    order_id INTEGER PRIMARY KEY,
    customer_id INTEGER NOT NULL,
    ordered_at TIMESTAMP NOT NULL,
    status TEXT NOT NULL,
    amount NUMERIC(12,2)
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_26_orders (order_id, customer_id, ordered_at, status, amount) VALUES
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

SELECT * FROM pg_temp.practice_day_26_orders;


select customer_id, sum(case when status='completed' then 1 else 0 end) as completed,
	   sum(case when status='cancelled' then 1 else 0 end) as cancelled
from pg_temp.practice_day_26_orders
group by customer_id
order by customer_id