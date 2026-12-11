# Pandas · День 09 из 84 · Лучший балл по уроку
# Для каждой пары «ученик, урок» покажи лучший балл за все попытки.
# Сохрани в result таблицу с колонками student, lesson, best.
# В attempts одна строка на попытку сдачи урока. Максимальная оценка — 100 баллов.

import pandas as pd

attempts = pd.DataFrame({
    'student': ['Аня', 'Лев', 'Аня', 'Лев', 'Ян', 'Аня'],
    'lesson': ['SQL', 'SQL', 'SQL', 'Python', 'SQL', 'Python'],
    'score': [80, 50, 90, 70, 40, 70],
})

# Запиши свой расчёт в result.
result = attempts.groupby(['student','lesson'], as_index=False).agg(best = ('score', 'max'))
print(result)