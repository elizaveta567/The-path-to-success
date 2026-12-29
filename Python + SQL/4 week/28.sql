SQL · D7 retention по каналам

Даты и когорты

Бизнес-задача

Маркетинг решает, где расширить рекламу. Сравни каналы по D7 retention (Day 7 Retention) — доле новичков, вернувшихся ровно на седьмой календарный день после регистрации.

Дано

В customers указаны дата регистрации и канал привлечения, в events — действия пользователей. Журнал полон по 31 января 2026 года включительно. Событие background_sync считается техническим.

Схема данных
pg_temp.practice_day_28_customers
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
pg_temp.practice_day_28_events
События · одна строка на действие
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
Время события
	TIMESTAMP
NOT NULL


event_name
Название события
	TEXT
NOT NULL
1 → 0…N
customers.customer_id ↔ events.user_id

Идентификатор пользователя в events соответствует идентификатору клиента.

В запросе используй полные имена таблиц из схемы. PK (Primary Key) — первичный ключ. NOT NULL — обязательное поле. Связи показывают, как сопоставлять строки. Внешние ключи (FOREIGN KEY) в учебных таблицах не заданы.

Задание

Для каждого канала channel рассчитай удержание на седьмой день после регистрации. День регистрации считай днём 0. Отсортируй по каналу.

users — число клиентов канала, у которых седьмой день наступил не позднее 31 января. Включи клиентов без событий.
returned — сколько из этих клиентов совершили хотя бы одно нетехническое действие ровно через 7 календарных дней после signup_date. Каждого учитывай один раз.
d7_pct — 100 × returned / users. Округли до двух знаков.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_28_customers;

CREATE TEMP TABLE practice_day_28_customers (
    customer_id INTEGER PRIMARY KEY,
    city TEXT,
    signup_date DATE NOT NULL,
    channel TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_28_customers (customer_id, city, signup_date, channel) VALUES
    (1, 'Москва', '2026-01-01', 'organic'),
    (2, 'Казань', '2026-01-02', 'ads'),
    (3, 'Москва', '2026-01-03', 'organic'),
    (4, 'Омск', '2026-01-04', 'referral'),
    (5, 'Казань', '2026-01-05', 'ads'),
    (6, NULL, '2026-01-06', 'organic'),
    (7, 'Москва', '2026-01-07', 'ads'),
    (8, 'Пермь', '2026-01-08', 'referral');

DROP TABLE IF EXISTS pg_temp.practice_day_28_events;

CREATE TEMP TABLE practice_day_28_events (
    event_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_time TIMESTAMP NOT NULL,
    event_name TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_28_events (event_id, user_id, event_time, event_name) VALUES
    (1, 1, '2026-01-01 10:00', 'view'),
    (2, 1, '2026-01-01 10:05', 'cart'),
    (3, 1, '2026-01-01 10:40', 'pay'),
    (4, 1, '2026-01-02 10:00', 'app_open'),
    (5, 1, '2026-01-02 10:01', 'app_open'),
    (6, 2, '2026-01-02 10:00', 'view'),
    (7, 2, '2026-01-03 10:00', 'app_open'),
    (8, 2, '2026-01-09 10:00', 'view'),
    (9, 3, '2026-01-03 10:00', 'view'),
    (10, 3, '2026-01-03 10:01', 'cart'),
    (11, 3, '2026-01-03 10:02', 'pay'),
    (12, 3, '2026-01-10 10:00', 'app_open'),
    (13, 4, '2026-01-04 10:00', 'background_sync'),
    (14, 4, '2026-01-05 10:00', 'view'),
    (15, 5, '2026-01-05 10:00', 'view'),
    (16, 5, '2026-01-05 10:01', 'pay'),
    (17, 5, '2026-01-06 10:00', 'app_open'),
    (18, 6, '2026-01-06 09:00', 'cart'),
    (19, 6, '2026-01-06 10:00', 'view'),
    (20, 6, '2026-01-07 10:00', 'app_open'),
    (21, 7, '2026-01-07 10:00', 'view'),
    (22, 7, '2026-01-08 10:00', 'view'),
    (23, 7, '2026-01-08 10:01', 'cart'),
    (24, 7, '2026-01-08 10:02', 'pay');

COMMIT;

SELECT * FROM pg_temp.practice_day_28_customers;

SELECT * FROM pg_temp.practice_day_28_events;



select c.channel,
	   count(distinct c.customer_id) as users,
	   count(distinct e.user_id) as returned,
	   round(100.0*count(distinct e.user_id)/nullif(count(distinct c.customer_id),0),2) as d7_pct
from pg_temp.practice_day_28_customers c 
left join pg_temp.practice_day_28_events e
on e.user_id=c.customer_id 
and c.signup_date + interval '7 days' = e.event_time::date
and e.event_name!='background_sync'
where c.signup_date+interval '7 days' <='2026-01-31'
group by c.channel
