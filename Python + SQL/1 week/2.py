#Python · Какие товары появились и исчезли

#Дано
yesterday = [101, 102, 102, 104]
today = [102, 103, 104, 105, 105]
#Задание

#Напиши compare_catalogs(yesterday, today).
#Верни два отсортированных списка. 
#В первом — ID товаров, которые появились сегодня, во втором — ID товаров, которые исчезли.
#Повторы ID внутри выгрузки считай одной записью.


def compare_catalogs(yesterday, today):
    y = set(yesterday)
    t = set(today)

    new_t = sorted(t-y)
    new_y = sorted(y-t)

    return new_t, new_y

print(compare_catalogs(yesterday, today))