DROP TABLE IF EXISTS orders;

CREATE TABLE orders (
    id SERIAL PRIMARY KEY,
    user_id INTEGER NOT NULL,
    product_id INTEGER NOT NULL,
    quantity INTEGER NOT NULL,
    total_price DECIMAL(10,2) NOT NULL,
    order_date TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    status VARCHAR(20) DEFAULT 'pending'
);

INSERT INTO orders (user_id, product_id, quantity, total_price, status) VALUES
(1, 1, 1, 1299.99, 'completed'),
(2, 2, 2, 59.98, 'completed'),
(3, 3, 1, 249.99, 'shipped'),
(4, 4, 1, 89.99, 'completed'),
(5, 5, 3, 179.97, 'pending'),
(6, 6, 2, 79.98, 'shipped'),
(7, 7, 5, 124.95, 'completed'),
(8, 8, 4, 79.96, 'pending'),
(9, 9, 1, 199.99, 'completed'),
(10, 10, 2, 29.98, 'shipped');