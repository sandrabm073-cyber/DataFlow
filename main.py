from database import conectar

conexion = conectar()
cursor = conexion.cursor()

cursor.execute("SELECT * FROM products;")
productos = cursor.fetchall()

print("=== PRODUCTOS ===")

for producto in productos:
    print(f"ID: {producto[0]}")
    print(f"Nombre: {producto[1]}")
    print(f"Categoría: {producto[2]}")
    print(f"Precio: {producto[3]} €")
    print("--------------------")

cursor.close()
conexion.close()