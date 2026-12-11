# Pandas · День 08 из 84 · Цена клика
# Посчитай стоимость клика в каждом канале, где были клики.
# Раздели расходы всех его объявлений на все клики канала.
# Сохрани в result таблицу с колонками channel, cpc.
# В ads одна строка на объявление. Поле cost — расходы в рублях.

import pandas as pd

ads = pd.DataFrame({
    'ad': [1, 2, 3, 4, 5],
    'channel': ['поиск', 'лента', 'поиск', 'лента', 'почта'],
    'cost': [100, 60, 80, 40, 30],
    'clicks': [10, 20, 5, 0, 0],
})


totals = ads.groupby('channel', as_index=False).agg(total_clicks = ('clicks','sum'), total_cost = ('cost','sum'))
active = totals[totals['total_clicks']!=0]
active['cpc'] = active['total_cost']/active['total_clicks']
result = active[['channel','cpc']]
print(result)


