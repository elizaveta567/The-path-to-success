# Python · День 11 из 84 · Проверка подпоследовательности
# Можно ли вычеркнуть несколько символов из big и получить small? Разрешается вычеркнуть все символы или оставить строку целиком.

def solve(small, big):
    if small == big:
        return True

    k = 0
    for i in big:
        if small[k]==i and k<len(small):
            k+=1
    return k==len(small)
    

print(solve('ace', 'abcde')) 


# Эталонное решение:
