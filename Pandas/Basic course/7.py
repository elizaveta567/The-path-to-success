import pandas as pd
import matplotlib.pyplot as plt
df = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates = ['order_date', 'signup_date'])


# 1) Постройте горизонтальную столбчатую диаграмму числа заказов по городам, отсортированную по убыванию.

df_1 = df['city'].value_counts().sort_values().plot.barh(title='Количество заказов по городам')
df_1.set_xlabel('Заказы')
df_1.set_ylabel('Город')
plt.show()


# 2) Постройте столбчатый график выручки завершённых заказов по категориям.

df_1 = df[df['status']=='completed'].groupby('category').agg(revenue = ('order_total_rub','sum')).sort_values('revenue')
df_1 = df_1.plot.barh(title = 'Выручка по категориям')
df_1.set_xlabel('Выручка')
df_1.set_ylabel('Категории')
plt.show()


# 3) Сравните число завершённых заказов и выручку по категориям в одной таблице.

df_1 = (df[df['status']=='completed']
       .groupby('category')
       .agg(cnt = ('order_id','count'), revenue = ('order_total_rub','sum'))
       .sort_values('revenue', ascending=False))


# 4) Постройте график дневной выручки завершённых заказов.

df_1 = df[df['status']=='completed'].groupby('order_date').agg(revenue = ('order_total_rub','sum'))
df_1 = df_1.plot.line(title = 'Дневная выручка')
df_1.set_xlabel('Дата')
df_1.set_ylabel('Выручка')
plt.show()


# 5) Постройте boxplot цен и покажите три заказа с самой высокой ценой единицы товара.

df['price'].dropna().plot.box(title='Цена за единицы товара')
plt.show()
print(df[['order_id','product','price']].sort_values('price', ascending=False).head(3))


# 6) Вычислите Q1, Q3, IQR и границы выбросов по правилу 1,5×IQR.

df_1 = df['price'].dropna()
Q1 = df_1.quantile(0.25)
Q3 = df_1.quantile(0.75)
IQR = Q3-Q1
V = IQR*1.5
print(f'Q1: {Q1}, Q3: {Q3}, IQR: {IQR}, Выбросы: {(Q1-V, Q3+V)}')


# 7) Найдите строки с ценами за границами 1,5×IQR.

Q1 = df['price'].quantile(0.25)
Q3 = df['price'].quantile(0.75)
IQR = Q3-Q1
V = IQR*1.5
print(df[(df['price']>=Q1-V)&(df['price']>=Q3+V)].head())


# 8) Ограничьте цены 5-м и 95-м процентилями в отдельном столбце, не меняя исходные значения.


df['price_clipped'] = df['price'].clip(lower=df['price'].quantile(0.05), upper=df['price'].quantile(0.95))
print(df.head())


# 9) Постройте по городам график доли завершённых заказов.

df_1 = df.dropna(subset='city')
df_1['bool'] = df_1['status']=='completed'
df_1.groupby('city').agg(share=('bool','mean')).sort_values('share').plot.barh(title='Доля завершенных заказов')
plt.show()

# 10) Проверьте вывод: какая категория лидирует по выручке, а какая — по числу завершённых заказов?

df_1 = df[df['status']=='completed'].groupby('category').agg(cnt=('order_id','count'), revenue=('order_total_rub','sum'))
print('По числу заказов:', df_1['cnt'].idxmax())
print('По выручке:',df_1['revenue'].idxmax())