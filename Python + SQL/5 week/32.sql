SQL · Товары без продаж

Соединения и гранулярность

Бизнес-задача

Какие товары за весь период ни разу не попали в заказ? Менеджер каталога проверит, есть ли они на складе и видны ли их карточки на витрине.

Дано

В products перечислены все товары каталога. В items хранятся позиции заказов. Один product_id может встречаться во многих позициях.

Схема данных
pg_temp.practice_day_32_products
Каталог · одна строка на товар
Поле	Тип / ограничения

product_id
PK
Идентификатор товара
	INTEGER
NOT NULL


category
Категория товара
	TEXT
NOT NULL


price
Справочная цена; не цена исторической продажи
	NUMERIC(12,2)
NOT NULL
pg_temp.practice_day_32_items
Позиции заказов · одна строка на позицию
Поле	Тип / ограничения

line_id
PK
Идентификатор позиции
	INTEGER
NOT NULL


order_id
Идентификатор заказа
	INTEGER
NOT NULL


product_id
Идентификатор товара
	INTEGER
NOT NULL


qty
Количество единиц
	INTEGER
NOT NULL


unit_price
Цена единицы в заказе
	NUMERIC(12,2)
NOT NULL
1 → 0…N
products.product_id ↔ items.product_id

Товар может встречаться в нескольких позициях заказов.

В запросе используй полные имена таблиц из схемы. PK (Primary Key) — первичный ключ. NOT NULL — обязательное поле. Связи показывают, как сопоставлять строки. Внешние ключи (FOREIGN KEY) в учебных таблицах не заданы.

Задание

Для товаров, которые ни разу не встречаются в items, верни product_id и категорию category. Отсортируй по product_id.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_32_products;

CREATE TEMP TABLE practice_day_32_products (
    product_id INTEGER PRIMARY KEY,
    category TEXT NOT NULL,
    price NUMERIC(12,2) NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_32_products (product_id, category, price) VALUES
    (1, 'Напитки', 100),
    (2, 'Снеки', 50),
    (3, 'Фрукты', 100),
    (4, 'Еда', 400),
    (5, 'Напитки', 70),
    (6, 'Еда', 300);

DROP TABLE IF EXISTS pg_temp.practice_day_32_items;

CREATE TEMP TABLE practice_day_32_items (
    line_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    qty INTEGER NOT NULL,
    unit_price NUMERIC(12,2) NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_32_items (line_id, order_id, product_id, qty, unit_price) VALUES
    (1, 101, 1, 1, 100),
    (2, 102, 1, 2, 100),
    (3, 104, 2, 1, 50),
    (4, 106, 3, 2, 100),
    (5, 107, 1, 1, 100),
    (6, 107, 3, 1, 100),
    (7, 110, 4, 1, 400),
    (8, 112, 2, 2, 60),
    (9, 113, 2, 2, 60),
    (10, 115, 3, 1, 90),
    (11, 117, 1, 1, 100),
    (12, 118, 3, 3, 100),
    (13, 119, 2, 1, 50),
    (14, 120, 4, 1, 80);

COMMIT;

SELECT * FROM pg_temp.practice_day_32_products;

SELECT * FROM pg_temp.practice_day_32_items;


select p.product_id, p.category
from pg_temp.practice_day_32_products p
left join pg_temp.practice_day_32_items i
on p.product_id=i.product_id
where i.product_id is null
order by p.product_id