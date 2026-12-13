# Pandas · День 12 из 84 · Сумма после возвратов
# Сколько осталось от каждого платежа после всех возвратов? Сохрани в ответе и платежи без возвратов.
# Сохрани в result таблицу с колонками id, net.
# В payments одна строка на платёж, id — его номер. В refunds каждая строка — отдельный возврат по платежу.

import pandas as pd

payments = pd.DataFrame({
    'id': [1, 2, 3, 4, 5],
    'client': ['А', 'Б', 'А', 'В', 'Б'],
    'amount': [300, 100, 200, 50, 120],
})

refunds = pd.DataFrame({
    'id': [1, 1, 3, 5],
    'refund': [50, 30, 200, 20],
})

# Запиши свой расчёт в result.
ref = refunds.groupby('id', as_index=False).agg(refund = ('refund','sum'))
joined = payments.merge(ref, on='id', how='left')
joined['net'] = joined['amount']-joined['refund'].fillna(0)
result = joined[['id','net']]
print(result)
