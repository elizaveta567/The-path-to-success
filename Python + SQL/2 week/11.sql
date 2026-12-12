SQL · Календарь с нулевой выручкой

Даты и когорты

Дано

Все строки учебного набора доступны в SQL подготовки ниже. В таблице orders поле amount — сумма заказа до возвратов. Возвраты учитывай только там, где это указано. Неизвестные значения — NULL. В запросе используй полные имена таблиц из схемы.

Схема данных
pg_temp.practice_day_11_daily
Дневная выручка · некоторые даты отсутствуют
Поле	Тип / ограничения

dt
PK
Календарная дата
	DATE
NOT NULL


revenue
Выручка за день
	NUMERIC(12,2)
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Покажи выручку за каждый день 1–7 января, включая отсутствующее 3 января как 0. Верни dt, revenue.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_11_daily;

CREATE TEMP TABLE practice_day_11_daily (
    dt DATE PRIMARY KEY,
    revenue NUMERIC(12,2) NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_11_daily (dt, revenue) VALUES
    ('2026-01-01', 100),
    ('2026-01-02', 200),
    ('2026-01-04', 50),
    ('2026-01-05', 0),
    ('2026-01-06', 300),
    ('2026-01-07', 100),
    ('2026-01-08', 150);

COMMIT;

SELECT * FROM pg_temp.practice_day_11_daily;



select g.dt::date, coalesce(revenue,0) as revenue
from generate_series (
	(select min(dt) from pg_temp.practice_day_11_daily),
	(select max(dt) from pg_temp.practice_day_11_daily),
	interval '1 days'
) as g(dt) left join pg_temp.practice_day_11_daily d
on d.dt=g.dt::date
where g.dt::date <> '2026-01-08'::date