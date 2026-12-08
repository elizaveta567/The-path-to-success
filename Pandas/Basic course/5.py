import pandas as pd

df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])

# 1) Пронумеруйте заказы каждого пользователя по дате: 1, 2, 3…

orders = df.sort_values(['user_id','order_date'])[['user_id','order_id','order_date']].copy()
orders['rank'] = orders.groupby('user_id').cumcount()+1
print(orders)


# 2) Для каждого заказа покажите дату предыдущего заказа того же пользователя.

orders = df.sort_values(['user_id','order_date'])[['user_id','order_id','order_date']].copy()
orders['lag'] = orders.groupby('user_id')['order_date'].shift(1)


# 3) Посчитайте число дней с предыдущего заказа пользователя.

orders = df.sort_values(['user_id','order_date'])[['user_id','order_id','order_date']].copy()
orders['lag'] = orders.groupby('user_id')['order_date'].shift(1)
orders['diff'] = (orders['order_date'] - orders['lag']).dt.days


# 4) Вычислите накопленную выручку завершённых заказов каждого покупателя по дате.

orders = df[df['status']=='completed'][['user_id', 'order_id','order_date', 'order_total_rub']].copy()
orders = orders.sort_values(['user_id','order_date'])
orders['np_sum'] = orders.groupby('user_id')['order_total_rub'].cumsum()


# 5) Дайте завершённым заказам плотный ранг по сумме внутри каждого города: самый крупный — 1.

orders = df[df['status']=='completed'][['city','order_total_rub']].copy()
orders['rank'] = orders.groupby('city')['order_total_rub'].rank(method='dense',ascending=False)


# 6) Прикрепите к каждой строке общее число заказов её пользователя.

orders = df.copy()
orders['total_orders'] = orders.groupby('user_id')['order_id'].transform('count')



# 7) Посчитайте долю завершённого заказа в суммарной выручке его покупателя.

orders = df[df['status']=='completed'][['user_id','order_id','order_total_rub']].copy()
orders['total_sum'] = orders.groupby('user_id')['order_total_rub'].transform('sum')
orders['share'] = orders['order_total_rub']/orders['total_sum']


# 8) Найдите первый заказ каждого пользователя по дате.

orders = df.sort_values(['user_id','order_date'])[['user_id','order_id','order_date']].copy()
orders['rank'] = orders.groupby('user_id')['order_date'].cumcount()+1
orders = orders[orders['rank']==1]


# 9) Для каждого завершённого заказа покажите сумму предыдущего завершённого заказа того же пользователя.

orders = df[df['status']=='completed'].sort_values(['user_id','order_date'])[['user_id','order_id','order_date','order_total_rub']].copy()
orders['prev_order'] = orders.groupby('user_id')['order_total_rub'].shift(1)



# 10)Пронумеруйте завершённые заказы внутри каждого города по дате оформления.

orders = df[df['status']=='completed'].copy()
orders = orders.sort_values(['city','order_date'])[['city','order_id','order_date']]
orders['rank'] = orders.groupby('city').cumcount()+1



