# Pandas · День 10 из 84 · Сколько обращений у команды
# Сколько обращений любого статуса получила каждая команда, у которой есть обращения?
# Сохрани в result таблицу с колонками team, tickets_count.
# Строка tickets — обращение. Поле minutes показывает,
# сколько минут оно было в работе к моменту выгрузки. В agents каждый сотрудник указан один раз.

import pandas as pd

tickets = pd.DataFrame({
    'ticket': [1, 2, 3, 4, 5, 6],
    'agent': ['A', 'B', 'A', 'C', 'B', 'A'],
    'minutes': [10, 35, 20, 50, 15, 30],
    'status': ['closed', 'closed', 'closed', 'open', 'open', 'closed'],
})

agents = pd.DataFrame({
    'agent': ['A', 'B', 'C', 'D'],
    'team': ['чат', 'телефон', 'чат', 'почта'],
})

# Запиши свой расчёт в result.
joined = agents.merge(tickets, on='agent')
result = joined.groupby('team', as_index=False).agg(tickets_count = ('ticket','count'))

print(result)