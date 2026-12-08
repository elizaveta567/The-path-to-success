#Python · Добавить категории товаров к заказам

#Дано

#Есть список заказов и справочник товаров. В справочнике каждый product_id уникален.
#Несколько заказов могут содержать один и тот же товар.

orders = [
    {"order_id": 101, "product_id": 10},
    {"order_id": 102, "product_id": 30},
    {"order_id": 103, "product_id": 20},
    {"order_id": 104, "product_id": 10},
]

products = [
    {"product_id": 10, "category": "Продукты"},
    {"product_id": 20, "category": "Товары для дома"},
]
#Задание

#Напиши enrich_orders(orders, products). Верни новый список словарей,
#добавив каждому заказу поле category из справочника. Если товара в справочнике нет, запиши None.
#Сохрани все заказы, их порядок и остальные поля. Исходные списки и словари должны сохранить своё содержимое.

#Python · Добавить категории товаров к заказам

#Дано

#Есть список заказов и справочник товаров. В справочнике каждый product_id уникален.
#Несколько заказов могут содержать один и тот же товар.

orders = [
    {"order_id": 101, "product_id": 10},
    {"order_id": 102, "product_id": 30},
    {"order_id": 103, "product_id": 20},
    {"order_id": 104, "product_id": 10},
]

products = [
    {"product_id": 10, "category": "Продукты"},
    {"product_id": 20, "category": "Товары для дома"},
]
#Задание

#Напиши enrich_orders(orders, products). Верни новый список словарей,
#добавив каждому заказу поле category из справочника. Если товара в справочнике нет, запиши None.
#Сохрани все заказы, их порядок и остальные поля. Исходные списки и словари должны сохранить своё содержимое.


def enrich_orders(orders, products):
    b = []
    for order in orders:
        d = {}
        d['order_id'] = order['order_id']
        d['product_id'] = order['product_id']
        d['category'] = None
        for product in products:
            if order['product_id']==product['product_id']:
                d['category'] = product['category']
                break
        b.append(d)

    return b
print(enrich_orders(orders, products))


"Эталонное решение"

def enrich_orders(orders, products):
    # Создаём справочник для поиска категории по ID.
    categories = {
        product["product_id"]: product["category"]
        for product in products
    }

    enriched = []
    for order in orders:
        row = order.copy()
        row["category"] = categories.get(order["product_id"])
        enriched.append(row)

    return enriched