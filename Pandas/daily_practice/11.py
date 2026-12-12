# Pandas · День 11 из 84 · Лучший день сети по выручке
# В какой день суммарная выручка сети была самой высокой? При равенстве покажи все такие дни и выручку.
# Сохрани в result таблицу с колонками day, revenue.
# В sales хранится дневная выручка магазинов, по одной строке на магазин и день продаж.

import pandas as pd

sales = pd.DataFrame({
    'store': ['А', 'Б', 'А', 'В', 'Б', 'А'],
    'day': [1, 1, 2, 2, 2, 3],
    'amount': [120, 90, 80, 50, 160, 40],
})

# Запиши свой расчёт в result.
grouped_day = sales.groupby('day', as_index=False).agg(revenue=('amount','sum'))
grouped_day['rank'] = grouped_day['revenue'].rank(method='first', ascending=False)
result = grouped_day[grouped_day['rank']==1][['day','revenue']]
print(result)

# или
totals = sales.groupby('day', as_index=False).agg(revenue=('amount','sum'))
result = totals[totals['revenue']==totals['revenue'].max()]
print(result)