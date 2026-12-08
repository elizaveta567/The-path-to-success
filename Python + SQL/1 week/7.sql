SQL · Что изменилось в прайс-листе

Дано

pg_temp.practice_day_7_prices_yesterday(product_id, price) и pg_temp.practice_day_7_prices_today(product_id, price). В каждой таблице один товар встречается максимум один раз, цены заполнены.

Схема данных
pg_temp.practice_day_7_prices_yesterday
Вчерашний срез · одна строка на товар
Поле	Тип / ограничения

product_id
PK
Идентификатор товара
	INTEGER
NOT NULL


price
Цена товара
	NUMERIC(12,2)
NOT NULL
↕
Сопоставление по product_id

Один товар может быть в обоих срезах или только в одном. В каждом срезе его ID уникален.

pg_temp.practice_day_7_prices_today
Сегодняшний срез · одна строка на товар
Поле	Тип / ограничения

product_id
PK
Идентификатор товара
	INTEGER
NOT NULL


price
Цена товара
	NUMERIC(12,2)
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Выведи product_id, вчерашнюю цену, сегодняшнюю цену и тип изменения — added, removed или price_changed. Товары с прежней ценой пропусти. Для отсутствующей цены выведи NULL.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебные данные для дня 7.
-- Выполни весь скрипт, затем решай задачу в этом же подключении.
-- Повторный запуск восстановит исходные данные этого дня.
BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_7_prices_today;
DROP TABLE IF EXISTS pg_temp.practice_day_7_prices_yesterday;

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_7_prices_yesterday (
    product_id INTEGER PRIMARY KEY,
    price NUMERIC(12,2) NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_7_prices_yesterday (product_id, price) VALUES
    (1, 100),
    (2, 200),
    (3, 300);

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_7_prices_today (
    product_id INTEGER PRIMARY KEY,
    price NUMERIC(12,2) NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_7_prices_today (product_id, price) VALUES
    (1, 120),
    (2, 200),
    (4, 400);

COMMIT;

-- Посмотри исходные строки перед решением.
SELECT * FROM pg_temp.practice_day_7_prices_yesterday ORDER BY product_id;
SELECT * FROM pg_temp.practice_day_7_prices_today ORDER BY product_id;


(select y.product_id, y.price as yesterday_price, t.price as today_price, 'price_changed' as flag
from pg_temp.practice_day_7_prices_yesterday y join pg_temp.practice_day_7_prices_today t
on y.product_id=t.product_id
where t.price!=y.price)
union
(select y.product_id, y.price yesterday_price, null as today_price, 'removed' as flag
from pg_temp.practice_day_7_prices_yesterday y left join pg_temp.practice_day_7_prices_today t on
y.product_id=t.product_id
where t.product_id is null)
union
(select t.product_id, null as yesterday_price, t.price as today_price, 'added' as flag
from pg_temp.practice_day_7_prices_today t left join pg_temp.practice_day_7_prices_yesterday y on 
y.product_id=t.product_id
where y.product_id is null
)
order by product_id