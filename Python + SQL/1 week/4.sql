SQL · DAU по журналу событий

Дано

pg_temp.practice_day_4_events(event_id, user_id, event_date, event_name).
События app_open, product_view и purchase считаются активностью. background_sync — техническое событие.

Схема данных
pg_temp.practice_day_4_events
Журнал событий · одна строка на событие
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


event_name
Название события
	TEXT
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Посчитай DAU для каждой даты, которая встречается в журнале. Если в этот день были только технические события, выведи 0.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебные данные для дня 4.
-- Выполни весь скрипт, затем решай задачу в этом же подключении.
-- Повторный запуск восстановит исходные данные этого дня.
BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_4_events;

-- CREATE TEMP размещает таблицу в pg_temp текущего подключения.
CREATE TEMP TABLE practice_day_4_events (
    event_id INTEGER PRIMARY KEY,
    user_id INTEGER NOT NULL,
    event_date DATE NOT NULL,
    event_name TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_4_events (event_id, user_id, event_date, event_name) VALUES
    (1, 1, '2026-11-01', 'app_open'),
    (2, 1, '2026-11-01', 'product_view'),
    (3, 1, '2026-11-01', 'product_view'),
    (4, 2, '2026-11-01', 'purchase'),
    (5, 3, '2026-11-01', 'background_sync'),
    (6, 3, '2026-11-02', 'background_sync');

COMMIT;

-- Посмотри исходные строки перед решением.
SELECT * FROM pg_temp.practice_day_4_events ORDER BY event_id;


select event_date,
	   count(distinct case when event_name in ('app_open', 'product_view', 'purchase') then user_id else null end) as DAU
from pg_temp.practice_day_4_events
group by event_date