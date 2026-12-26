-- MOSTRAR: PRODUCTOS +50€
SELECT * FROM products WHERE unit_price > 50;

-- MOSTRAR: PRODUCTOS -100€
SELECT * FROM products WHERE unit_price < 100;

-- MOSTRAR: CLIENTES BARCELONA
SELECT * FROM customers WHERE city = 'Barcelona';

-- MOSTRAR: CLIENTES ESPAÑA
SELECT * FROM customers WHERE country = 'Spain';

-- MOSTRAR: NOMBRE Y PRECIO PRODUCTOS
SELECT name, unit_price FROM products;

-- MOSTRAR: PEDIDOS PENDIENTES
SELECT * FROM orders WHERE status = 'Pending';



-- ORDENAR: CARO A BARATO
SELECT * FROM products ORDER BY unit_price DESC;

-- ORDENAR: CLIENTES ALFABETICAMENTE
SELECT * FROM customers ORDER BY name ASC;

-- MOSTRAR: PRODUCTOS ENTRE 20 Y 100€
SELECT * FROM products WHERE unit_price BETWEEN 20 AND 100;

-- MOSTRAR: PEDIDOS COMPLETADOS O PENDIENTES
SELECT * FROM orders WHERE status = 'Completed' OR status= 'Pending';

-- MOSTRAR: PRODUCTOS "accesories"
SELECT * FROM products WHERE category = 'accessories';

-- MOSTRAR: TOP 3 PRODUCTOS MAS CAROS
SELECT * FROM products ORDER BY unit_price DESC LIMIT 3;



-- CONTAR: CANTIDAD CLIENTES
SELECT COUNT(*) AS total_clientes FROM customers;

-- CALCULAR: PRECIO MEDIO PRODUCTOS
SELECT AVG(unit_price) AS precio_medio FROM products;

-- OBTENER: PRECIO MAX Y MIN
SELECT MAX(unit_price) AS precio_maximo,
       MIN(unit_price) AS precio_minimo
FROM products;

-- CONTAR: CUANTOS PRODUCTOS HAY POR CATEGORIA
SELECT category, COUNT(*) AS cantidad FROM products GROUP BY category;

-- CONTAR: PEDIDOS POR CADA ESTADO
SELECT status, COUNT(*) AS cantidad FROM orders GROUP BY status;

-- MOSTRAR: CATEGORIAS CON +1 PRODUCTO
SELECT category, COUNT(*) AS cantidad FROM products GROUP BY category HAVING COUNT(*) > 1;



-- MOSTRAR: "PEDIDOS + NOMBRE CLIENTE"
SELECT orders.id, customers.name, orders.status FROM orders 
INNER JOIN customers ON orders.customer_id = customers.id;

-- MOSTRAR: PRODUCTOS DE CADA PEDIDO
SELECT order_items.order_id, products.name, order_items.quantity FROM order_items
INNER JOIN products ON order_items.product_id = products.id;

-- MOSTRAR: "NOMBRE CLIENTE + PRODUCTOS"
SELECT customers.name, products.name AS producto FROM customers
INNER JOIN orders ON customers.id = orders.customer_id
INNER JOIN order_items ON orders.id = order_items.order_id
INNER JOIN products ON order_items.product_id = products.id;

-- MOSTRAR: TODOS LOS CLIENTES (CON O SIN PEDIDOS)
SELECT customers.name, orders.id FROM customers
LEFT JOIN orders ON customers.id = orders.customer_id;

-- MOSTRAR: "PEDIDOS COMPLETADOS + NOMBRE CLIENTE"
SELECT orders.id, customers.name, orders.status FROM orders
INNER JOIN customers ON orders.customer_id = customers.id 
WHERE orders.status = 'Completed';


-- CALCULAR: IMPORTE TOTAL X PEDIDO
SELECT order_id, SUM(quantity * unit_price) AS total FROM order_items
GROUP BY order_id;

-- CALCULAR: INGRESOS DE LOS PEDIDOS COMPLETADOS
SELECT SUM(order_items.quantity * order_items.unit_price) AS ingresos FROM order_items
INNER JOIN orders ON order_items.order_id = orders.id
WHERE orders.status = 'Completed';

-- IDENTIFICAR: EL PRODUCTO MAS VENDIDO
SELECT products.name, SUM(order_items.quantity) AS unidades_vendidas FROM products
INNER JOIN order_items ON products.id = order_items.product_id
INNER JOIN orders ON order_items.order_id = orders.id
WHERE orders.status = 'Completed'
GROUP BY products.id, products.name
ORDER BY unidades_vendidas DESC LIMIT 1;

-- IDENTIFICAR: CLIENTE QUE MAS HA GASTADO
SELECT customers.name, SUM(order_items.quantity * order_items.unit_price) AS gasto FROM customers
INNER JOIN orders ON customers.id = orders.customer_id
INNER JOIN order_items ON orders.id = order_items.order_id
WHERE orders.status = 'Completed'
GROUP BY customers.id, customers.name
ORDER BY gasto DESC LIMIT 1;

-- CALCULAR: DINERO GASTADO X CLIENTE
SELECT customers.name, SUM(order_items.quantity * order_items.unit_price) AS gasto FROM customers
INNER JOIN orders ON customers.id = orders.customer_id
INNER JOIN order_items ON orders.id = order_items.order_id
WHERE orders.status = 'Completed'
GROUP BY customers.id, customers.name
ORDER BY gasto DESC;

-- CALCULAR: UNIDADES VENDIDAS X CATEGORIA
SELECT products.category, SUM(order_items.quantity) AS unidades_vendidas FROM products
INNER JOIN order_items ON products.id = order_items.product_id
INNER JOIN orders ON order_items.order_id = orders.id
WHERE orders.status = 'Completed'
GROUP BY products.category;



-- MOSTRAR: PRODUCTOS CON 0 VENTAS
SELECT * FROM products
WHERE id NOT IN (
    SELECT order_items.product_id
    FROM order_items
    INNER JOIN orders
    ON order_items.order_id = orders.id
    WHERE orders.status = 'Completed'
    AND order_items.product_id IS NOT NULL
);

-- MOSTRAR: CLIENTES QUE HAN GASTADO + QUE LA MEDIA
WITH gasto_clientes AS (
    SELECT customers.id, customers.name, SUM(order_items.quantity * order_items.unit_price) AS gasto FROM customers
    INNER JOIN orders ON customers.id = orders.customer_id
    INNER JOIN order_items ON orders.id = order_items.order_id
    WHERE orders.status = 'Completed'
    GROUP BY customers.id, customers.name
)
SELECT * FROM gasto_clientes
WHERE gasto > (SELECT AVG(gasto) FROM gasto_clientes);


-- CREAR VIEW: RESUMEN PEDIDOS
CREATE VIEW resumen_pedidos AS
SELECT orders.id AS pedido_id, customers.name AS cliente, orders.status,
       SUM(order_items.quantity * order_items.unit_price) AS total FROM orders 
INNER JOIN customers ON orders.customer_id = customers.id
INNER JOIN order_items ON orders.id = order_items.order_id
GROUP BY orders.id, customers.name, orders.status;

SELECT * FROM resumen_pedidos;


-- SUBCONSULTA: PARA ENCONTRAR PRODUCTOS +€ QUE EL PRECIO MEDIO
SELECT * FROM products
WHERE unit_price > (SELECT AVG(unit_price) FROM products);


-- CTE PARA CALCULAR VENTAS POR CLIENTE
WITH ventas_cliente AS (
    SELECT customers.id, customers.name, SUM(order_items.quantity * order_items.unit_price) AS total FROM customers
    INNER JOIN orders ON customers.id = orders.customer_id
    INNER JOIN order_items ON orders.id = order_items.order_id
    WHERE orders.status = 'Completed'
    GROUP BY customers.id, customers.name
)

SELECT * FROM ventas_cliente
ORDER BY total DESC;


-- CLASIFICAR CLIENTES SEGUN GASTO, FUNCIONES DE VENTANA
WITH gasto_clientes AS (SELECT customers.id, customers.name,
           COALESCE(SUM(order_items.quantity * order_items.unit_price), 0) AS gasto
    FROM customers
    LEFT JOIN orders ON customers.id = orders.customer_id AND orders.status = 'Completed'
    LEFT JOIN order_items ON orders.id = order_items.order_id
    GROUP BY customers.id, customers.name
)

SELECT name, gasto, RANK() OVER (ORDER BY gasto DESC) AS posicion FROM gasto_clientes
ORDER BY posicion;
