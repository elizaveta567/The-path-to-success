# Python · День 15 из 84 · Самые загруженные три дня
# В списке указано число заказов по дням. Найди самую большую сумму за три дня подряд. Если дней меньше трёх, верни None.

def solve(orders):
    if len(orders)<3:
        return None
    
    np = sum(orders[:3])
    mx = sum(orders[:3])
    for i in range(1, len(orders)-2):
        np = np - orders[i-1] + orders[i+2]
        if np>mx:
            mx = np

    return mx

print(solve([2, 1, 7, 5, 0]))  # Ожидается: 13


