CREATE TABLE customers (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	email VARCHAR(150) UNIQUE NOT NULL,
	city VARCHAR(100) NOT NULL,
	country VARCHAR(100) NOT NULL
);


CREATE TABLE products (
	id SERIAL PRIMARY KEY,
	name VARCHAR(100) NOT NULL,
	category VARCHAR(100) NOT NULL,
	unit_price NUMERIC(10,2) NOT NULL,
	CHECK (unit_price >= 0) 
);


CREATE TABLE orders (
	id SERIAL PRIMARY KEY,
	customer_id INTEGER NOT NULL,
	FOREIGN KEY (customer_id) REFERENCES customers(id),
	order_date TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
	status VARCHAR(20) NOT NULL,
	CHECK (status IN('Pending', 'Completed', 'Cancelled'))
);


CREATE TABLE order_items (
	id SERIAL PRIMARY KEY,
	order_id INTEGER NOT NULL,
	FOREIGN KEY (order_id) REFERENCES orders(id),
	product_id INTEGER NOT NULL,
	FOREIGN KEY (product_id) REFERENCES products(id),
	quantity INTEGER NOT NULL,
	CHECK (quantity > 0),
	unit_price NUMERIC(10,2) NOT NULL,
	CHECK (unit_price >= 0)
);