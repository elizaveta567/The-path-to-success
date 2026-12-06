#Python · Последняя версия заказа

#Дано

#Кортежи содержат ID заказа, номер версии и статус.
#Номер версии уникален в пределах заказа. Записи идут в произвольном порядке.

updates = [
    (101, 2, "completed"),
    (102, 1, "created"),
    (101, 1, "created"),
    (102, 3, "cancelled"),
    (102, 2, "paid"),
]
#Задание

#Напиши latest_order_statuses(updates). 
#Верни словарь, где ключ — ID заказа, а значение — статус версии с наибольшим номером.

def latest_order_statuses(updates):
    d = {}
    for order in updates:
        if order[0] not in d.keys():
            d[order[0]] = (order[1], order[2]) 
        else:
            if order[1] > d[order[0]][0]:
                d[order[0]] = (order[1], order[2])

    for k,v in d.items():
        d[k] = v[1]

    return d

print(latest_order_statuses(updates))