SQL · Две самые высокие суммы заказа в каждом городе

Дано

pg_temp.practice_day_2_orders(order_id, city, amount, status).

Схема данных
pg_temp.practice_day_2_orders
Заказы · одна строка на заказ
Поле	Тип / ограничения

order_id
PK
Идентификатор заказа
	INTEGER
NOT NULL


city
Город заказа
	TEXT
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

Среди завершённых заказов найди две наибольшие различные суммы в каждом городе. Выведи все заказы с этими суммами и их место. Одинаковые суммы получают одинаковое место, следующее место идёт без пропуска.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебные данные для дня 2.
-- Выполни весь скрипт, затем решай задачу в этом же подключении.
-- Повторный запуск восстановит исходные данные этого дня.
BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_2_orders;

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_2_orders (
    order_id INTEGER PRIMARY KEY,
    city TEXT NOT NULL,
    amount NUMERIC(12,2) NOT NULL,
    status TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_2_orders (order_id, city, amount, status) VALUES
    (101, 'Москва', 1200, 'completed'),
    (102, 'Москва', 1200, 'completed'),
    (103, 'Москва', 900, 'completed'),
    (104, 'Москва', 800, 'completed'),
    (105, 'Москва', 5000, 'cancelled'),
    (201, 'Казань', 700, 'completed'),
    (202, 'Казань', 400, 'completed'),
    (203, 'Казань', 400, 'completed');

COMMIT;

-- Посмотри исходные строки перед решением.
SELECT * FROM pg_temp.practice_day_2_orders ORDER BY order_id;



with df_init as 
	(select order_id, city, amount, dense_rank()over(partition by city order by amount desc) as rnk
	from practice_day_2_orders
	where status='completed'
	)
select order_id, city, amount, rnk
from df_init 
where rnk<=2