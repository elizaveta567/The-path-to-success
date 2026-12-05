# 1) Загрузите единый файл pandas_orders.csv так, чтобы order_date и signup_date сразу стали датами.

import pandas as pd

df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])



# 2) Проверьте, что в загруженной таблице 507 заказов и что оба столбца дат имеют тип datetime.


print(len(df))
print(df['order_date'].dtype)
print(df['signup_date'].dtype)


# 3) Покажите первые пять заказов.

print(df.head())


# 4) Узнайте число строк и столбцов таблицы orders.

print(f'Количество строк: {df.shape[0]}', f'Количество столбцов: {df.shape[1]}')


# 5) Получите список имён столбцов orders.
print(df.columns.tolist())


# 6) Посмотрите типы данных каждого столбца и общую сводку.

print(df.info())


# 7) Получите числовую статистику по заказам.

print(df.describe())


# 8) Выберите price как Series, а затем как одноимённый DataFrame.

print(df['price'])
print(df[['price']])


print(type(df['price']))
print(type(df[['price']]))



# 9) Создайте копию заказов и переименуйте price в unit_price_rub.

df_copy = df.copy()
df_copy = df.copy.rename(columns = {'price': 'unit_price_rub'})
print(df_copy)


# 10) Проверьте, сколько уникальных идентификаторов заказов в таблице.


print(df['order_id'].nunique())
