#Pandas · Заказы от 300 рублей

#Выбери все заказы на сумму от 300 рублей включительно. Учитывай любой статус и сохрани все колонки.

#Сохрани в result таблицу с колонками order_id, status, amount.

#Данные

#Одна строка — один заказ. Поле amount содержит сумму в рублях.

import pandas as pd

orders = pd.DataFrame({
    'order_id': [101, 102, 103, 104, 105],
    'status': ['paid', 'cancelled', 'paid', 'paid', 'paid'],
    'amount': [200, 450, 300, 120, 500],
})


result = orders[orders['amount']>=300]
print(result)