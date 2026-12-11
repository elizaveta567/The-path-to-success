# Pandas · День 07 из 84 · Кто доставил заказ
# Добавь к каждой доставке имя курьера из справочника. Если курьер выполнил две доставки, в результате должны остаться обе строки.
# Сохрани в result таблицу с колонками delivery_id, courier_id, name.
# В deliveries одна строка на доставку. В couriers каждый курьер указан один раз. Все курьеры из таблицы доставок есть в справочнике.

import pandas as pd

deliveries = pd.DataFrame({
    'delivery_id': [101, 102, 103],
    'courier_id': [2, 1, 2],
})
couriers = pd.DataFrame({
    'courier_id': [1, 2],
    'name': ['Анна', 'Лев'],
})

# Запиши свой расчёт в result.
result = deliveries.merge(couriers, on='courier_id')

print(result)


