# Python · День 16 из 84 · Анаграммы
# Можно ли переставить символы первой строки и получить вторую? Учитывай все символы и регистр.


def solve(a, b):
    if len(a)!=len(b):
        return False

    d = {}
    h = {}
    for i in range(len(a)):
        d[a[i]] = d.get(a[i],0)+1
        h[b[i]] = h.get(b[i],0)+1
    
    for k,v in d.items():
        if k not in h.keys() or v!=h[k]:
            return False


    return True


    

print(solve('aab', 'abb')) 