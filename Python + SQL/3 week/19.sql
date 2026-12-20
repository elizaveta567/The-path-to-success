SQL · Проверки обязательных полей

Качество и сверка

Дано

Все строки учебного набора доступны в SQL подготовки ниже. В таблице orders поле amount — сумма заказа до возвратов. Возвраты учитывай только там, где это указано. Неизвестные значения — NULL. В запросе используй полные имена таблиц из схемы.

Схема данных
pg_temp.practice_day_19_raw_events
Сырые события · возможны дубли и пропуски
Поле	Тип / ограничения

event_id
Идентификатор события
	INTEGER
NULL допустим


user_id
Идентификатор пользователя
	INTEGER
NULL допустим


event_time
Время события
	TIMESTAMP
NULL допустим


loaded_at
Время загрузки версии
	TIMESTAMP
NOT NULL

PK — первичный ключ; NOT NULL — обязательное поле.

Задание

Верни total, missing_user и missing_time. Одну строку можно учитывать сразу в нескольких счётчиках нарушений.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_19_raw_events;

CREATE TEMP TABLE practice_day_19_raw_events (
    event_id INTEGER,
    user_id INTEGER,
    event_time TIMESTAMP,
    loaded_at TIMESTAMP NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_19_raw_events (event_id, user_id, event_time, loaded_at) VALUES
    (1, 1, '2026-01-01 10:00', '2026-01-01 10:01'),
    (1, 1, '2026-01-01 10:00', '2026-01-01 10:02'),
    (2, 2, '2026-01-01 11:00', '2026-01-01 11:01'),
    (3, NULL, '2026-01-02 10:00', '2026-01-02 10:01'),
    (4, 99, '2026-01-02 11:00', '2026-01-02 11:01'),
    (5, 3, NULL, '2026-01-03 10:00'),
    (2, 3, '2026-01-01 11:00', '2026-01-01 11:02');

COMMIT;

SELECT * FROM pg_temp.practice_day_19_raw_events;



select count(*) as total, sum(case when user_id is null then 1 end) as missing_user,
       sum(case when event_time is null then 1 end) as missing_time
from pg_temp.practice_day_19_raw_events