# Pandas · День 04 из 84 · Выручка каждого магазина
# Сколько рублей выручил каждый магазин? Покажи по одной строке на магазин.
# Сохрани в result таблицу с колонками store, amount.
# Одна строка — одна продажа товара в магазине. Поле amount содержит сумму продажи в рублях.

import pandas as pd

sales = pd.DataFrame({
    'store': ['Арбат', 'Парк', 'Арбат', 'Парк', 'Арбат'],
    'product': ['чай', 'хлеб', 'хлеб', 'чай', 'чай'],
    'amount': [200, 80, 60, 150, 100],
})

# Запиши свой расчёт в result.
result = sales.groupby('store', as_index=False).agg(amount = ('amount', 'sum')).sort_values('amount', ascending=False)

print(result)





