#Python · Средний чек по городам

#Дано

#Каждый кортеж содержит город, статус заказа и итоговую сумму в рублях.

orders = [
    ("Москва", "completed", 1200),
    ("Москва", "completed", 800),
    ("Москва", "cancelled", 3000),
    ("Казань", "completed", 600),
    ("Казань", "completed", 1000),
    ("Омск", "cancelled", 700),
]
#Задание

#Напиши average_check_by_city(orders). Верни словарь со средним чеком по городам, округлённым до двух знаков.

def average_check_by_city(orders):
    d = {}
    for i in orders:
        x,y,z = i
        if y=='completed':
            if x not in d.keys():
                d[x] = (z,1)
            else:
                d[x]= (d[x][0]+z, d[x][1]+1)

    for k,v in d.items():
        d[k] = round(d[k][0]/d[k][1],2)

    return d

print(average_check_by_city(orders))