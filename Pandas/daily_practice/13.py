# Pandas · День 13 из 84 · Лидеры последнего дня
# За последний день выгрузки найди клиентов с наибольшим числом оплаченных заказов.
# Покажи число таких заказов и средний чек каждого лидера.
# Сохрани в result таблицу с колонками client, orders_count, avg_check.
# Каждая строка orders — один заказ. Поле day — номер дня.

import pandas as pd

orders = pd.DataFrame({
    'order_id': [1, 2, 3, 4, 5, 6, 7],
    'client': ['A', 'A', 'A', 'A', 'B', 'B', 'C'],
    'day': [1, 2, 2, 2, 2, 2, 2],
    'status': ['paid', 'paid', 'paid', 'cancelled', 'paid', 'paid', 'paid'],
    'amount': [900, 100, 300, 800, 150, 350, 700],
})

# Запиши свой расчёт в result.
preparation = orders[(orders['status']=='paid')&(orders['day']==orders['day'].max())]
grouped = preparation.groupby('client', as_index=False).agg(orders_count=('order_id','count'), avg_check=('amount','mean'))
result = grouped[grouped['orders_count']==grouped['orders_count'].max()]
print(result)
