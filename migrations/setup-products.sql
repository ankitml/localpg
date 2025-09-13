DROP TABLE IF EXISTS products;

CREATE TABLE products (
    id SERIAL PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    description TEXT,
    price DECIMAL(10,2) NOT NULL,
    category VARCHAR(50),
    stock_quantity INTEGER DEFAULT 0,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (name, description, price, category, stock_quantity) VALUES
('Laptop Pro 15', 'High-performance laptop with 16GB RAM and 512GB SSD', 1299.99, 'Electronics', 50),
('Wireless Mouse', 'Ergonomic wireless mouse with long battery life', 29.99, 'Electronics', 200),
('Office Chair', 'Comfortable ergonomic office chair with lumbar support', 249.99, 'Furniture', 30),
('Coffee Maker', 'Automatic drip coffee maker with programmable timer', 89.99, 'Appliances', 45),
('Backpack', 'Durable waterproof backpack with laptop compartment', 59.99, 'Accessories', 80),
('Desk Lamp', 'LED desk lamp with adjustable brightness and color temperature', 39.99, 'Lighting', 60),
('Water Bottle', 'Insulated stainless steel water bottle 32oz', 24.99, 'Accessories', 150),
('Notebook Set', 'Set of 3 premium notebooks with 100 pages each', 19.99, 'Stationery', 100),
('Bluetooth Headphones', 'Noise-cancelling wireless headphones', 199.99, 'Electronics', 35),
('Phone Case', 'Protective case for smartphone with card holder', 14.99, 'Accessories', 120);