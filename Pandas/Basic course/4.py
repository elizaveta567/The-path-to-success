import pandas as pd

orders = pd.read_csv('C:/Users/User/Desktop/Файлы для пандас курса/pandas_orders.csv', parse_dates=['order_date','signup_date'])

# Убираю из фактов данные клиента и регион, чтобы потом потренировать их присоединение
order_facts = orders.drop(columns=["user_name", "segment", "signup_date", "home_city", "region"])

known_users = orders.dropna(subset=["user_name"])  # Оставляю заказы с заполненной карточкой клиента
# Беру поля карточки
users = known_users[["user_id", "user_name", "segment", "signup_date", "home_city"]]
# Оставляю одну карточку на клиента, а не на каждый заказ
users = users.drop_duplicates(subset="user_id")

# Для справочника нужны и город, и его регион
known_cities = orders.dropna(subset=["city", "region"])
regions = known_cities[["city", "region"]]  # Оставляю только поля справочника регионов
regions = regions.drop_duplicates(subset="city")  # Оставляю одну строку на город



# 1) Присоедините к фактам заказов имя и сегмент покупателя, сохранив все 507 заказов.

users_copy = users[['user_id','user_name','segment']]
print(order_facts.merge(users_copy,on='user_id', how='left'))


# 2) Оставьте только заказы, для которых найдена карточка покупателя.

print(order_facts.merge(users,on='user_id'))


# 3) Найдите покупателей без завершённых заказов через OUTER JOIN.

order_facts = order_facts[order_facts['status']=='completed'].rename(columns={'user_id':'id'})
joined = order_facts.merge(users, left_on='id',right_on='user_id', how='outer')
print(joined[joined['id'].isna()][['user_id','user_name']])


# 4)Соедините факты с покупателями, если ключ в правой таблице переименован в id.

users = users.rename(columns = {'user_id':'id'})
print(order_facts.merge(users, left_on='user_id', right_on='id'))



# 5) Найдите заказы, для которых не нашлось карточки покупателя.

joined = order_facts.merge(users, on='user_id', how='left')
print(joined[joined['user_name'].isna()])


#Но лучше с indicator=True - он добавляет отдельный столбец (_merge), который показывает 'both' - ключ есть
#и в левом и правом датафрейме, 'left_only' - только в левом, 'right_only' - только в правом

joined = order_facts.merge(users, on='user_id', how='left', indicator=True)
without_card = joined['_merge']=='left_only'
print(joined.loc[without_card, ['order_id','user_id']])



# 6) Добавьте к каждому заказу регион по городу доставки.

print(order_facts.merge(regions, on='city', how='left'))


# 7) Сравните число строк после LEFT и INNER JOIN заказов с карточками покупателей.

print(len(order_facts.merge(users, on='user_id', how='left')))
print(len(order_facts.merge(users, on='user_id', how='inner')))


# 8) Присоедините город проживания клиента рядом с городом доставки и различите одноимённые столбцы.

users = users[['user_id','home_city']].rename(columns = {'home_city':'city'})
joined = order_facts.merge(users, on='user_id', how='left',suffixes=('_delivery','_home'))
print(joined[['order_id','city_delivery','city_home']])

# 9) После соединения найдите завершённые заказы клиентов сегмента vip.

joined = order_facts.merge(users, on='user_id')
print(joined[ (joined['status']=='completed') & (joined['segment']=='vip')])


# 10) Посчитайте выручку завершённых заказов по сегментам покупателей.

joined = order_facts.merge(users, on='user_id')
print(joined[ joined['status']=='completed'].groupby('segment', as_index=False).agg(revenue = ('order_total_rub','sum')))
