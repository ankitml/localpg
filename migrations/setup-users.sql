DROP TABLE IF EXISTS users;

CREATE TABLE users (
    id SERIAL PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    age INTEGER,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO users (username, email, first_name, last_name, age) VALUES
('john_doe', 'john@example.com', 'John', 'Doe', 28),
('jane_smith', 'jane@example.com', 'Jane', 'Smith', 32),
('bob_wilson', 'bob@example.com', 'Bob', 'Wilson', 25),
('alice_brown', 'alice@example.com', 'Alice', 'Brown', 29),
('charlie_davis', 'charlie@example.com', 'Charlie', 'Davis', 35),
('emma_jones', 'emma@example.com', 'Emma', 'Jones', 27),
('frank_miller', 'frank@example.com', 'Frank', 'Miller', 41),
('grace_taylor', 'grace@example.com', 'Grace', 'Taylor', 23),
('henry_moore', 'henry@example.com', 'Henry', 'Moore', 38),
('ivy_clark', 'ivy@example.com', 'Ivy', 'Clark', 31);