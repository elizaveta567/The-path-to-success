SQL · D1 retention по датам регистрации

Дано

pg_temp.practice_day_1_users(user_id, signup_date) — одна строка на пользователя. pg_temp.practice_day_1_events(event_id, user_id, event_date) — одна строка на действие. Выгрузка полная по 3 ноября 2026 года включительно.

Схема данных
pg_temp.practice_day_1_users
Пользователи · одна строка на пользователя
Поле	Тип / ограничения

user_id
PK
Идентификатор пользователя
	INTEGER
NOT NULL


signup_date
Дата регистрации
	DATE
NOT NULL
1 → 0…N
Связь по user_id

У одного пользователя может быть несколько событий или ни одного.

pg_temp.practice_day_1_events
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


event_date
Дата события
	DATE
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Для каждой даты регистрации выведи дату, число новых пользователей, число вернувшихся и D1 retention в процентах. Округли процент до двух знаков и отсортируй результат по дате.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебные данные для дня 1.
-- Выполни весь скрипт, затем решай задачу в этом же подключении.
-- Повторный запуск восстановит исходные данные этого дня.
BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_1_events;
DROP TABLE IF EXISTS pg_temp.practice_day_1_users;

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_1_users (
    user_id INTEGER PRIMARY KEY,
    signup_date DATE NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_1_users (user_id, signup_date) VALUES
    (1, '2026-11-01'),
    (2, '2026-11-01'),
    (3, '2026-11-01'),
    (4, '2026-11-01'),
    (5, '2026-11-02'),
    (6, '2026-11-02'),
    (7, '2026-11-03');

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_1_events (
    event_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_date DATE NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_1_events (event_id, user_id, event_date) VALUES
    (1, 1, '2026-11-02'),
    (2, 1, '2026-11-02'),
    (3, 1, '2026-11-02'),
    (4, 2, '2026-11-02'),
    (5, 3, '2026-11-03'),
    (6, 5, '2026-11-02'),
    (7, 7, '2026-11-03');

COMMIT;

-- Посмотри исходные строки перед решением.
SELECT * FROM pg_temp.practice_day_1_users ORDER BY user_id;
SELECT * FROM pg_temp.practice_day_1_events ORDER BY event_id;




select u.signup_date as date, count(distinct u.user_id) as new_user, count(distinct e.user_id) as reter_user,
round(100.0*count(distinct e.user_id)/count(distinct u.user_id),2) as D1
from practice_day_1_users u left join practice_day_1_events e on u.user_id=e.user_id and u.signup_date = e.event_date - interval '1 days'
where u.signup_date < date '2026-11-03'
group by u.signup_date