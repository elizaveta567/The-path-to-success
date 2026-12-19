# Pandas · День 16 из 84 · Товары с разными ценами
# Какие товары покупали по двум или более разным ценам за единицу? Для каждого покажи самую низкую и высокую цену.
# Сохрани в result таблицу с колонками sku, low, high.
# В items одна строка на позицию чека. Поле price — цена за единицу, qty — количество.

import pandas as pd

items = pd.DataFrame({
    'receipt': [1, 1, 2, 2, 3, 3],
    'sku': ['чай', 'хлеб', 'чай', 'чай', 'мёд', 'хлеб'],
    'qty': [2, 1, 1, 1, 3, 1],
    'price': [40, 60, 50, 50, 30, 60],
})

# Запиши свой расчёт в result.
result = items.groupby('sku', as_index=False).agg(low = ('price','min'), high = ('price','max'))
result = result[result['high']!=result['low']]
print(result)

items['new'] = items.groupby('sku')['price'].cumsum()
