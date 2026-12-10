import pandas as pd

df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])


# 1) Одной цепочкой оставьте завершённые заказы и поля для отчёта: номер, город, дата, сумма.

print(df[df['status']=='completed'][['order_id','city','order_date','order_total_rub']])


# 2) Покажите пять завершённых заказов с самой большой суммой после скидки.

print(df[df['status']=='completed'].sort_values('order_total_rub', ascending=False)[['order_id','order_date','order_total_rub']].head())


# 3) Постройте городской отчёт: число завершённых заказов и сумма выручки.

print(df[df['status']=='completed'].groupby('city', as_index=False).agg(cnt_order = ('order_id','count'), revenue=('order_total_rub','sum')).sort_values('revenue', ascending=False))



# 4) Присоедините регионы из того же CSV и посчитайте выручку завершённых заказов по регионам.

orders = order_facts.merge(regions, on='city')
orders = (orders[orders['status']=='completed']
          .groupby('region', as_index=False)
          .agg(revenue=('order_total_rub','sum'))
          .sort_values('revenue', ascending=False))
print(orders)


# 5) После соединения с покупателями посчитайте выручку завершённых заказов по сегментам.

orders = order_facts[order_facts['status']=='completed']
with_users = orders.merge(users, on='user_id')
rev_segment = (with_users
               .groupby('segment', as_index=False)
               .agg(revenue=('order_total_rub','sum'))
               .sort_values('revenue', ascending=False))
print(rev_segment)



# 6) Переведите на pandas SQL-логику: 
#WHERE status='completed', GROUP BY city, SUM(order_total_rub), ORDER BY сумма DESC.


print(df[df['status']=='completed']
      .groupby('city', as_index=False)
      .agg(revenue=('order_total_rub','sum'))
      .sort_values('revenue', ascending=False))


# 7) Добавьте HAVING к городскому отчёту: оставьте города с не меньше чем 30 уникальными покупателями.

orders = (df[df['status']=='completed']
      .groupby('city', as_index=False)
      .agg(revenue=('order_total_rub','sum'), unique_cnt=('user_id','nunique'))
      .sort_values('revenue', ascending=False))

orders = orders[orders['unique_cnt']>=30]
print(orders)


# 8) Постройте помесячную выручку завершённых заказов по городам.

orders = df[df['status']=='completed'].copy()
orders['month'] = orders['order_date'].dt.to_period('M')
rev_month = (orders
             .groupby(['city','month'], as_index=False)
             .agg(revenue=('order_total_rub','sum'))
             .sort_values('month'))
print(rev_month)



# 9) Сравните по товарным категориям количество завершённых заказов и выручку.

orders = df[df['status']=='completed']
group_category = (orders
                  .groupby('category', as_index=False)
                  .agg(cnt_order = ('order_id','count'), revenue= ('order_total_rub','sum'))
                  .sort_values('revenue', ascending=False))


# 10) Соберите полный отчёт: уберите строки без города или суммы,
# оставьте завершённые заказы, 
# присоедините покупателей и посчитайте по городам заказы, уникальных клиентов и выручку.

clear_order_facts = order_facts.dropna(subset=['city','order_total_rub'])
completed_order = clear_order_facts[clear_order_facts['status']=='completed']
joined = completed_order.merge(users, on='user_id', how='left')
end = (joined
       .groupby('city', as_index=False)
       .agg(cnt_order = ('order_id','count'), user = ('user_id','nunique'), revenue=('order_total_rub','sum')))
print(end)

