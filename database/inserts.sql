INSERT INTO customers (name, email, city, country) VALUES
	('Ana', 'ana@example.com', 'Barcelona', 'Spain'),
	('David', 'david@example.com', 'Madrid', 'Spain'),
	('Laura', 'laura@example.com', 'Valencia', 'Spain'),
	('Pablo', 'pablo@example.com', 'Sevilla', 'Spain'),
	('Marta', 'marta@example.com', 'Barcelona', 'Spain');

INSERT INTO products (name, category, unit_price) VALUES
	('Laptop', 'computers', 899.99),
	('Wireless Mouse', 'accessories', 24.99),
	('Mechanical Keyboard', 'accessories', 59.99),
	('Monitor', 'displays', 199.99),
	('Headphones', 'audio', 79.99);

INSERT INTO orders (customer_id, status) VALUES
	(1, 'Completed'),
	(2, 'Pending'),
	(3, 'Cancelled'),
	(4, 'Pending'),
	(5, 'Completed');

S