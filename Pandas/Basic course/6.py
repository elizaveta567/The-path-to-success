import pandas as pd

df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])

# 1) Посчитайте число пропусков в каждом столбце orders.

orders = df.copy()
print(orders.isna().sum().sort_values(ascending=False))


# 2) Выберите заказы с неизвестной ценой.

orders = df.copy()
orders = orders[orders['price'].isna()][['order_id','price']]
print(orders)


# 3) Заполните пропущенную цену нулём в копии таблицы.

orders = df.copy()
orders['price'] = orders['price'].fillna(0)
print(orders)


# 4) Удалите строки, где нет города или цены, но сохраните строки с пустым promo_code.

orders = df.copy()
orders = orders.dropna(subset=['city','price'])
print(orders)


# 5) Возьмите первые восемь цен из CSV, испортите одно значение текстом и безопасно верните числовой тип.

orders = df['price'].iloc[0:8].astype(str).copy()
orders.iloc[3] = 'пау'
orders = pd.to_numeric(orders, errors='coerce')
print(orders)

# 6) Возьмите первые восемь дат заказа, испортите одну строку и преобразуйте даты с обработкой ошибки.

orders = df['order_date'].head(8).astype(str).copy()
orders[2] = 'пау пау'
orders = pd.to_datetime(orders, errors = 'coerce')


# 7) Создайте год, месяц и день недели из даты заказа.

orders = df.copy()
orders['year'] = orders['order_date'].dt.year
orders['month'] = orders['order_date'].dt.month
orders['weekday'] = orders['order_date'].dt.day_name()
print(orders[['order_id','order_date','year','month','weekday']])


# 8) Найдите товары со словом «кофе», учитывая пропуски и разный регистр.

print(df[df['product'].str.contains('кофе', case=False, na=False)])

# case = False делает то же самое, что и lower(), na=False не учитывает пропуски(возвращает для них null)


# 9) Нормализуйте названия продуктов: уберите пробелы по краям и приведите к нижнему регистру.

orders = df.copy()
orders['product'] = orders['product'].str.strip().str.lower()
print(orders['product'])


# 10) Преобразуйте price в целые числа с поддержкой пропусков.

orders = df.copy()
orders['price'] = pd.to_numeric(orders['price'], errors = 'coerce')

# или

orders['price'] = orders['price'].astype('Int64')