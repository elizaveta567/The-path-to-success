# Pandas · День 03 из 84 · Крупные оплаченные заказы
# Какие оплаченные заказы стоили не меньше 300 рублей? Покажи номер и сумму.
# Сохрани в result таблицу с колонками order_id, amount.
# Одна строка — один заказ. Поле amount содержит сумму в рублях.

import pandas as pd

orders = pd.DataFrame({
    'order_id': [101, 102, 103, 104, 105],
    'status': ['paid', 'cancelled', 'paid', 'paid', 'paid'],
    'amount': [200, 450, 300, 120, 500],
})

# Запиши свой расчёт в result.
result = orders[(orders['status']=='paid') & (orders['amount']>=300)][['order_id','amount']]

print(result)