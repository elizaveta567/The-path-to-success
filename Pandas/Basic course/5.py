import pandas as pd

df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])

# 1) Пронумеруйте заказы каждого пользователя по дате: 1, 2, 3…

df['rank'] = df.groupby('user_id')['order_date'].rank()
print(df.sort_values(['user_id','order_date'])[['user_id','order_date','rank']].head(100))

# Важное замечание: по умолчанию ранг присваивает дробные значения и если у пользователя два заказа
# в один день, то ранг у них будет одинаковый, например 1.5 (среднее между 1 и 2), чтобы ранги были целые,
# нужно указать rank(method ='first'). Как альтернатива - эту задачу можно решить через cumcount()+1


# 2) Для каждого заказа покажите дату предыдущего заказа того же пользователя.

df_1 = df[['order_id','user_id','order_date']].copy()
df_1['prev_order'] = df_1.groupby('user_id')['order_date'].shift(1)
print(df_1.sort_values(['user_id','order_date']).head(20))



# 3) Посчитайте число дней с предыдущего заказа пользователя.

df_1 = df[['order_id','user_id','order_date']]
df_1['prev_order_date'] = df_1.groupby('user_id')['order_date'].shift(1)
df_1['diff'] = df_1['order_date']-df_1['prev_order_date']
print(df_1.sort_values(['user_id','order_date']).head(20))


# 4) Вычислите накопленную выручку завершённых заказов каждого покупателя по дате.

order_completed = df[df['status']=='completed'].sort_values(['user_id','order_date','order_id'])
order_completed['cumsum'] = order_completed.groupby('user_id')['order_total_rub'].cumsum()
print(order_completed[['user_id','order_date','cumsum']].head(20))


# 5) Дайте завершённым заказам плотный ранг по сумме внутри каждого города: самый крупный — 1.

order_completed = df[df['status']=='completed'][['city','order_total_rub']]
order_completed['rank'] = order_completed.groupby('city')['order_total_rub'].rank(method='dense',ascending=False)
print(order_completed.sort_values(['city','order_total_rub'], ascending=[True,False]).head(50))


# 6) Прикрепите к каждой строке общее число заказов её пользователя.

df['total_orders'] = df.groupby('user_id')['order_id'].transform('count')
print(df[['order_id','user_id','total_orders']].head(20))


# 7) Посчитайте долю завершённого заказа в суммарной выручке его покупателя.

orders = df.copy()
orders = orders[orders['status']=='completed']
orders['share'] = orders.groupby('user_id')['order_total_rub'].transform(lambda x : x/sum(x))
print(orders[['user_id','order_total_rub','share']].sort_values('user_id').head())


# 8) Найдите первый заказ каждого пользователя по дате.

orders = df.copy()
orders = orders.sort_values(['user_id','order_date'])
orders['rank'] = orders.groupby('user_id')['order_date'].cumcount()+1
print(orders[orders['rank']==1][['user_id','order_date']].sort_values('user_id').head(10))


# 9) Для каждого завершённого заказа покажите сумму предыдущего завершённого заказа того же пользователя.

orders = df.copy()
orders = orders[orders['status']=='completed'].sort_values(['user_id','order_date'])
orders['order_prev'] = orders.groupby('user_id')['order_total_rub'].shift(1)
print(orders[['user_id','order_date','order_total_rub','order_prev']].head())


# 10) Пронумеруйте завершённые заказы внутри каждого города по дате оформления.

orders = df.copy()
orders = orders[orders['status']=='completed'].sort_values(['city','order_date','order_id'])
orders['rank'] = orders.groupby('city')['order_date'].cumcount()+1
print(orders[['city','order_date','order_id','rank']].head(20))