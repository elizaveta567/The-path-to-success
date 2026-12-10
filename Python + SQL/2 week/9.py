#Python · Суммы строк

#Даны списки чисел разной длины.
#Верни сумму каждой строки в исходном порядке. Сумма пустой строки равна 0.

#Напиши функцию solve(rows).

#Пример
#solve([[2, 3], [], [-1, 4]])  # [5, 0, 3]


def solve(rows):
    d = []
    for i in rows:
        d.append(sum(i))
    return d

print(solve([[2, 3], [], [-1, 4]]))


#или

def solve(rows):
    d = []
    for row in rows:
        b = 0
        for j in row:
            b+=j
        d.append(b)
    return d

