from database import conectar
import matplotlib.pyplot as plt

conexion = conectar()
cursor = conexion.cursor()


# Ingresos totales
cursor.execute("""
    SELECT SUM(order_items.quantity * order_items.unit_price) AS ingresos FROM order_items
    INNER JOIN orders ON order_items.order_id = orders.id
    WHERE orders.status = 'Completed';
""")

ingresos = cursor.fetchone()[0]

print(f"Ingresos totales: {ingresos}€")




# Numero de clientes
cursor.execute("""
    SELECT COUNT(*) AS total_clientes FROM customers;

""")

clientes = cursor.fetchone()[0]

print(f"{clientes} clientes en total")




# Numero de pedidos
cursor.execute("""
    SELECT status, COUNT(*) AS total FROM orders GROUP BY status;
""")

pedidos = cursor.fetchall()

print("Pedidos totales por estado:")

for pedido in pedidos:
    print(f"{pedido[0]}: {pedido[1]} pedidos")




# Producto mas vendido
cursor.execute("""
    SELECT products.name, SUM(order_items.quantity) AS unidades
    FROM products
    INNER JOIN order_items ON products.id = order_items.product_id
    INNER JOIN orders ON order_items.order_id = orders.id
    WHERE orders.status = 'Completed'
    GROUP BY products.id, products.name
    ORDER BY unidades DESC
    LIMIT 1;
""")

producto_top = cursor.fetchone()

print(f"Producto más vendido: {producto_top[0]}")
print(f"Unidades vendidas: {producto_top[1]}")




# Cliente que más dinero ha gastado
cursor.execute("""
    SELECT customers.name, SUM(order_items.quantity * order_items.unit_price) AS gasto FROM customers
    INNER JOIN orders ON customers.id = orders.customer_id
    INNER JOIN order_items ON orders.id = order_items.order_id
    WHERE orders.status = 'Completed'
    GROUP BY customers.id, customers.name
    ORDER BY gasto DESC LIMIT 1;
""")

cliente_top = cursor.fetchone()

print(f"Cliente que más dinero ha gastado: {cliente_top[0]}")
print(f"Dinero gastado: {cliente_top[1]}€")




# Precio medio de los pedidos
cursor.execute("""
 SELECT AVG(total_pedido) FROM (
        SELECT SUM(order_items.quantity * order_items.unit_price) AS total_pedido
        FROM orders
        INNER JOIN order_items ON orders.id = order_items.order_id
        WHERE orders.status = 'Completed'
        GROUP BY orders.id)
    AS pedidos_totales;

""")

precio_medio = cursor.fetchone()[0]

print(f"Precio medio de los pedidos: {precio_medio:.2f}€")




# Ventas por categoria
cursor.execute("""
    SELECT products.category, SUM(order_items.quantity) AS unidades_vendidas FROM products
    INNER JOIN order_items ON products.id = order_items.product_id
    INNER JOIN orders ON order_items.order_id = orders.id
    WHERE orders.status = 'Completed'
    GROUP BY products.category;
""")

ventas = cursor.fetchall()

print(f"Ventas por categoria:")

for venta in ventas:
    print(f"{venta[0]}: {venta[1]} unidades")

# Graficos de ventas
cursor.execute("""
    SELECT products.category, SUM(order_items.quantity) FROM products
    INNER JOIN order_items ON products.id = order_items.product_id
    INNER JOIN orders ON order_items.order_id = orders.id
    WHERE orders.status = 'Completed'
    GROUP BY products.category;
""")

ventas = cursor.fetchall()

categorias = []
unidades = []

for venta in ventas:
    categorias.append(venta[0])
    unidades.append(venta[1])

plt.bar(categorias, unidades)

plt.title("Ventas por categoría")
plt.xlabel("Categorías")
plt.ylabel("Unidades vendidas")

plt.show()


cursor.close()
conexion.close()

