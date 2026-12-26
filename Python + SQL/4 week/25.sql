SQL · Нормализация email

Фильтры и значения

Бизнес-задача

Перед рассылкой команда заметила, что один адрес встречается в базе в нескольких вариантах. Очисти список, чтобы никто не получил два письма из-за регистра букв или случайного пробела.

Дано

В contacts адреса email могут повторяться в разном регистре и содержать пробелы по краям. Встречаются также пустые строки и NULL.

Схема данных
pg_temp.practice_day_25_contacts
Контакты · сырые адреса электронной почты
Поле	Тип / ограничения

row_id
PK
Идентификатор строки загрузки
	INTEGER
NOT NULL


email
Исходный email
	TEXT
NULL допустим

В запросе используй полное имя таблицы из схемы. PK (Primary Key) — первичный ключ. NOT NULL — обязательное поле.

Задание

Убери внешние пробелы и приведи адреса к нижнему регистру. Исключи NULL и адреса, которые после очистки пусты. Верни одну колонку email с уникальными адресами по алфавиту.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_25_contacts;

CREATE TEMP TABLE practice_day_25_contacts (
    row_id INTEGER PRIMARY KEY,
    email TEXT
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_25_contacts (row_id, email) VALUES
    (1, ' A@EXAMPLE.COM '),
    (2, 'a@example.com'),
    (3, 'b@example.com'),
    (4, ''),
    (5, NULL),
    (6, ' c@example.com ');

COMMIT;

SELECT * FROM pg_temp.practice_day_25_contacts;


select distinct lower(trim(email)) as email
from pg_temp.practice_day_25_contacts
where email is not null and email!=''
order by email