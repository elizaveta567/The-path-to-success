#Python · Частота промокодов

#Дано
codes = [" SALE ", "sale", "", "VIP", "vip ", "  ", "SALE"]
#Задание

#Напиши count_promo_codes(codes). Убери пробелы по краям, приведи коды к нижнему регистру,
#пропусти пустые значения и верни словарь с количеством использований каждого кода.


def count_promo_codes(codes):
    d = {}
    for code in codes:
        code = code.strip().lower()
        if len(code)!=0:
            d[code] = d.get(code, 0) + 1
    return d

print(count_promo_codes(codes))