import pandas as pd

df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])

# 1) Оставьте только order_id, city и price.

print(df[['order_id', 'city', 'price']])


# 2) Выберите заказы из Москвы.

print(df[df['city']=='Москва'])
print(df.query('city == "Москва"'))


# 3) Найдите московские заказы с ценой единицы товара больше 300 ₽.

print(df[(df['city']=='Москва')&(df['price']>300)])


# 4-5) Выберите заказы из Казани или Санкт-Петербурга.

print(df[df['city'].isin(['Казань', 'Санкт-Петербург'])])
print(df[ (df['city']=='Казань') |  (df['city']=='Санкт-Петербург')])


# 6) Найдите товары с ценой от 250 до 350 ₽ включительно.

print(df[df['price'].between(250, 300)])



# 7) Найдите заказы, где в названии товара есть «кофе», без учёта регистра и с обработкой пропусков.

print(df['product'].str.contains('кофе', case=False, na=False))


# 8) Выберите завершённые заказы, где город задан, и покажите только номер, город и статус.

print(df[(df['status']=='completed') & (df['city'].notna())][['order_id','city','status']])


# 9) Исключите отменённые заказы.

print(df[df['status']!='cancelled'])


# 10) Выведите три самых дорогих завершённых заказа по цене за единицу.

print(df[df['status']=='completed'].sort_values('price', ascending=False).head(3))
