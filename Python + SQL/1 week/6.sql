SQL · Выручка за день и накопительно

Дано

pg_temp.practice_day_6_orders(order_id, order_date, amount, status). amount — итоговая сумма заказа после скидок.

Схема данных
pg_temp.practice_day_6_orders
Заказы · одна строка на заказ
Поле	Тип / ограничения

order_id
PK
Идентификатор заказа
	INTEGER
NOT NULL


order_date
Дата заказа
	DATE
NOT NULL


amount
Сумма заказа
	NUMERIC(12,2)
NOT NULL


status
Статус заказа
	TEXT
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Для каждой даты с завершёнными заказами выведи выручку за день и накопительную выручку с начала выгрузки по эту дату включительно. Отсортируй по дате.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебные данные для дня 6.
-- Выполни весь скрипт, затем решай задачу в этом же подключении.
-- Повторный запуск восстановит исходные данные этого дня.
BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_6_orders;

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_6_orders (
    order_id INTEGER PRIMARY KEY,
    order_date DATE NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    status TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_6_orders (order_id, order_date, amount, status) VALUES
    (1, '2026-11-01', 100, 'completed'),
    (2, '2026-11-01', 50, 'completed'),
    (3, '2026-11-02', 200, 'completed'),
    (4, '2026-11-03', 300, 'cancelled');

COMMIT;

-- Посмотри исходные строки перед решением.
SELECT * FROM pg_temp.practice_day_6_orders ORDER BY order_id;



select order_date, sum(amount) as total_amount, sum(sum(amount))over(order by order_date) as np_sum
from pg_temp.practice_day_6_orders
where status='completed'
group by order_date
order by order_date