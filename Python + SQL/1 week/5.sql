SQL · Воронка «просмотр → корзина → оплата»

Дано

pg_temp.practice_day_5_events(event_id, user_id, event_time, event_name). В выгрузке события за один день. Названия шагов — view, cart, pay.

Схема данных
pg_temp.practice_day_5_events
События воронки · одна строка на событие
Поле	Тип / ограничения

event_id
PK
Идентификатор события
	INTEGER
NOT NULL


user_id
Идентификатор пользователя
	INTEGER
NOT NULL


event_time
Дата и время события
	TIMESTAMP
NOT NULL


event_name
Название события
	TEXT
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Выведи четыре числа — сколько пользователей просмотрели товар, сколько добавили товар в корзину после просмотра, сколько оплатили после такой корзины и какой процент просмотревших дошёл до оплаты. Для переходов используй строго более позднее время. Процент округли до двух знаков. Если просмотров нет, верни NULL для конверсии.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебные данные для дня 5.
-- Выполни весь скрипт, затем решай задачу в этом же подключении.
-- Повторный запуск восстановит исходные данные этого дня.
BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_5_events;

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_5_events (
    event_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_time TIMESTAMP NOT NULL,
    event_name TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_5_events (event_id, user_id, event_time, event_name) VALUES
    (1, 1, '2026-11-01 10:00:00', 'view'),
    (2, 1, '2026-11-01 10:02:00', 'cart'),
    (3, 1, '2026-11-01 10:03:00', 'pay'),
    (4, 2, '2026-11-01 10:00:00', 'cart'),
    (5, 2, '2026-11-01 11:00:00', 'view'),
    (6, 2, '2026-11-01 12:00:00', 'pay'),
    (7, 3, '2026-11-01 09:00:00', 'view'),
    (8, 3, '2026-11-01 09:05:00', 'cart'),
    (9, 4, '2026-11-01 10:00:00', 'pay');

COMMIT;

-- Посмотри исходные строки перед решением.
SELECT * FROM pg_temp.practice_day_5_events ORDER BY event_id;


with df as (select user_id,
	max(case when event_name='view' then event_time end) as view,
	max(case when event_name='cart' then event_time end) as cart,
	max(case when event_name='pay' then event_time end) as pay
from pg_temp.practice_day_5_events
group by user_id)
select count(view) as view,
	count(case when cart>view then 1 end) as cart,
	count(case when pay>cart and cart>view then 1 end) as pay,
	round(100.0*count(case when pay>cart and cart>view then 1 end)/count(view),2) as percent
from df
