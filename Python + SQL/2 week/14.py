# Python · День 14 из 84 · Начало совпадения
# Найди все индексы, с которых в строке text начинается непустая строка pattern. Совпадения могут перекрываться.

def solve(text, pattern):
    d = []
    for i in range(len(text)-len(pattern)+1):
        if text[i:i+len(pattern)]==pattern:
            d.append(i)
    return d

print(solve('абаба', 'аба'))  # Ожидается: [0, 2]
