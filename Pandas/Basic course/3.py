import pandas as pd

df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])

# 1) Посчитайте число завершённых заказов по городам.

print(df[df['status']=='completed'].groupby('city', as_index = False).agg(cnt_order = ('order_id', 'count')))


# 2) Посчитайте суммарную выручку завершённых заказов по городам.


print(df[df['status']=='completed'].groupby('city', as_index = False).agg(total_revenue = ('order_total_rub', 'sum')))


# 3) Для каждого города получите число завершённых заказов, их выручку и средний чек.

print((df[df['status']=='completed'].
    groupby('city', as_index = False).
    agg(order_cnt = ('order_id', 'count'),
        revenue = ('order_total_rub', 'sum'),
        average_order = ('order_total_rub', 'mean'))
    ))


# 4) Сгруппируйте заказы одновременно по городу и категории.

print(df.groupby(['city','category'], as_index=False).agg(order_cnt = ('order_id', 'count')))


# 5) Посчитайте число уникальных покупателей по каждому городу.

print(df.groupby('city', as_index=False).agg(unique_customer = ('user_id', 'nunique')))


# 6) Оставьте только города, в которых есть не меньше трёх заказов.

df_1 = df.groupby('city', as_index = False).agg(order_cnt = ('order_id', 'count'))
print(df_1[df_1['order_cnt']>=3])


# 7) Прикрепите к каждой строке среднюю цену её города.

df['average_city'] = df.groupby('city')['price'].transform('mean')


# 8) Посчитайте долю каждого завершённого заказа в выручке его города.

df_copy = df[df['status']=='completed'].copy()
df_copy['revenue_city'] = df_copy.groupby('city')['order_total_rub'].transform('sum')
df_copy['share'] = df_copy['price']/df_copy['revenue_city']


# 9) Сосчитайте заказы, включив отдельную группу для отсутствующего города.

print(df.groupby('city', dropna=False, as_index=False).agg(total_cnt = ('order_id', 'count')))


# 10) Сравните число строк и число заполненных цен в каждом городе.

print(df.groupby('city', as_index = False).agg(cnt_str = ('order_id', 'size'), cnt_fillna = ('price', 'count')))

