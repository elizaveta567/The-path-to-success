
#Pandas · Выручка и средний чек по городам

#Дано

#Каждая строка — отдельный заказ. Суммы заполнены. Статус completed означает завершённый заказ.

import pandas as pd

orders = pd.DataFrame({
    "order_id": [1, 2, 3, 4, 5],
    "city": ["Москва", "Москва", "Казань", "Казань", "Омск"],
    "status": ["completed", "cancelled", "completed", "completed", "cancelled"],
    "amount": [900, 500, 400, 800, 700],
})
#Задание

#Получи таблицу с городом, количеством завершённых заказов, 
#выручкой и средним чеком. Пропусти города без завершённых заказов.
# Отсортируй по городу, средний чек округли до двух знаков.

orders = orders[orders['status']=='completed']
orders = (orders
        .groupby('city', as_index=False)
        .agg(
            total_order = ('order_id', 'count'),
            revenue = ('amount', 'sum'),
            average_check = ('amount','mean')
            )
        .sort_values('city')
        )
orders['average_check'] = round(orders['average_check'],2)
print(orders)