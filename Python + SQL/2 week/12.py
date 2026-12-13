# Python · День 12 из 84 · Три соседних разных дня
# Сколько троек соседних дней имеют три разных канала продаж? Перекрывающиеся тройки учитывай.

def solve(channels):
    k = 0
    for i in range(len(channels)-2):
        if len(set([channels[i], channels[i+1], channels[i+2]]))==3:
            k+=1

    return k

print(solve(['A', 'B', 'C', 'A', 'A']))  # Ожидается: 2


