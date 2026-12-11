#Python · Точки разворота

#Верни индексы внутренних элементов, которые строго больше обоих соседей. Нумерация с нуля.

#Напиши функцию solve(nums).

#Пример
#solve([1, 4, 2, 5, 5, 0])  # [1]


def solve(nums):
    d = []
    for i in range(1, len(nums)-1):
        if nums[i]>nums[i+1] and nums[i]>nums[i-1]:
            d.append(i)
    return d

print(solve([1, 4, 2, 5, 5, 0]))