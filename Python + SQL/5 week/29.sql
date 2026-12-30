SQL · Две успешные оплаты одного заказа

Качество и сверка

Бизнес-задача

Клиент сообщил о возможном двойном списании. Платёжной команде нужны заказы с несколькими успешными попытками оплаты для сверки с банком. Сам по себе повтор в журнале ещё не доказывает двойное списание.

Дано

В payments одна строка — одна попытка оплаты. Успешная попытка имеет статус success, неудачная — failed. У заказа может быть несколько попыток.

Схема данных
pg_temp.practice_day_29_payments
Попытки оплаты · одна строка на попытку
Поле	Тип / ограничения

payment_id
PK
Идентификатор попытки
	INTEGER
NOT NULL


order_id
Идентификатор заказа
	INTEGER
NOT NULL


attempt_at
Время попытки
	TIMESTAMP
NOT NULL


status
success / failed — результат попытки
	TEXT
NOT NULL

В запросе используй полное имя таблицы из схемы. PK (Primary Key) — первичный ключ. NOT NULL — обязательное поле.

Задание

Найди заказы с двумя и более успешными попытками оплаты. Выведи order_id и successes — число всех успешных попыток по этому заказу, включая первую. Отсортируй по order_id.

SQL подготовки · PostgreSQL
-- PostgreSQL. Учебный набор; запускать в том же подключении, что и решение.

BEGIN;

DROP TABLE IF EXISTS pg_temp.practice_day_29_payments;

CREATE TEMP TABLE practice_day_29_payments (
    payment_id INTEGER PRIMARY KEY,
    order_id INTEGER NOT NULL,
    attempt_at TIMESTAMP NOT NULL,
    status TEXT NOT NULL
) ON COMMIT PRESERVE ROWS;

INSERT INTO pg_temp.practice_day_29_payments (payment_id, order_id, attempt_at, status) VALUES
    (1, 101, '2026-01-01 09:58', 'failed'),
    (2, 101, '2026-01-01 09:59', 'success'),
    (3, 102, '2026-01-03 09:58', 'success'),
    (4, 102, '2026-01-03 09:59', 'success'),
    (5, 104, '2026-01-02 10:58', 'failed'),
    (6, 104, '2026-01-02 10:59', 'failed'),
    (7, 106, '2026-01-03 11:58', 'success');

COMMIT;

SELECT * FROM pg_temp.practice_day_29_payments;


select order_id, count(*) as successes
from pg_temp.practice_day_29_payments
where status='success'
group by order_id 
having count(*)>=2
