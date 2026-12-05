#Python · Самые загруженные три дня подряд

#Дано

#Каждый элемент — число заказов за один день. Дни идут подряд, в списке минимум три элемента.

daily_orders = [2, 4, 1, 5, 4, 1]
#Задание

#Напиши busiest_three_days(daily_orders).
#Верни индекс начала трёхдневного периода и сумму заказов за него.
#При равенстве сумм выбери самый ранний период. Индексация начинается с нуля.

def busiest_three_days(daily_orders):
    idx = 0
    mx = sum(daily_orders[:3])
    for i in range(1, len(daily_orders)-2):
        if sum(daily_orders[i:i+3])>mx:
            mx = sum(daily_orders[i:i+3])
            idx = i
    return (idx, mx)

print(busiest_three_days(daily_orders))      