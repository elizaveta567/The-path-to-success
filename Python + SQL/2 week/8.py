#Python · Топ с разрешением ничьих

#Порядок

#Дано

#Используй стандартную библиотеку Python; исходные данные не меняй.

data = [('b', 20), ('a', 20), ('c', 30), ('d', 10)]
#Задание

#Напиши solve(data). Верни первые три пары по убыванию значения,
#при равенстве — по имени по алфавиту.


def solve(data):
    mx1 = data[0]
    mx2 = data[0]
    mx3 = data[0]
    for i in range(1, len(data)):
        if data[i][1] > mx1[1] or (data[i][1] == mx1[1] and data[i][0] < mx1[0]):
            mx3 = mx2
            mx2 = mx1
            mx1 = data[i]
        elif data[i][1] > mx2[1] or (data[i][1] == mx2[1] and data[i][0] < mx2[0]):
            mx3 = mx2
            mx2 = data[i]
        elif data[i][1] > mx3[1] or (data[i][1] == mx3[1] and data[i][0] < mx3[0]):
            mx3 = data[i]

    return [mx1, mx2, mx3]


print(solve(data))


'''Эталонное решение'''

def solve(data):
    return sorted(data, key=lambda x: (-х[1], x[0]))[:3]

# сортируем по ключу, где значения в убывание, а буквы в возрастании
