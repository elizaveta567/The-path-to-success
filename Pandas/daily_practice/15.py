# Pandas · День 15 из 84 · Загрузка курьеров
# Кто провёл в завершённых доставках не меньше 70 минут суммарно? Покажи курьера и минуты.
# Сохрани в result таблицу с колонками courier, minutes.
# В trips одна строка на доставку, minutes — длительность в минутах.

import pandas as pd

trips = pd.DataFrame({
    'trip': [1, 2, 3, 4, 5, 6],
    'courier': ['Ким', 'Лев', 'Ким', 'Ян', 'Лев', 'Ким'],
    'minutes': [20, 45, 40, 10, 30, 50],
    'status': ['done', 'done', 'done', 'cancelled', 'done', 'cancelled'],
})

# Запиши свой расчёт в result.
df = trips[trips['status']=='done']
grouped = df.groupby('courier', as_index=False)['minutes'].sum()
result = grouped[grouped['minutes']>=70]

print(result)
