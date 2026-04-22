CREATE DATABASE IF NOT EXISTS ecommerce_db;
USE ecommerce_db;

CREATE TABLE IF NOT EXISTS products (
    id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(120) NOT NULL,
    description TEXT NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    stock INT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

INSERT INTO products (name, description, price, stock)
VALUES
('Wireless Mouse', 'Ergonomic wireless mouse', 19.99, 50),
('Mechanical Keyboard', 'RGB keyboard with blue switches', 69.99, 25),
('USB-C Cable', '1 meter fast-charging cable', 9.99, 100);
