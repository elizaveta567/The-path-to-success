# Python · День 13 из 84 · Группировка по длине
# Разложи слова по их длине. Верни словарь, где каждой длине соответствует список слов в исходном порядке.

def solve(words):
    d = {}
    for i in words:
        if len(i) not in d:
            d[len(i)] = [i]
        else:
            d[len(i)] = d[len(i)]+[i]
    return d

print(solve(['a', 'bc', 'd', '']))  # Ожидается: {1: ['a', 'd'], 2: ['bc'], 0: ['']}