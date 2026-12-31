CREATE DATABASE store;

USE store;

CREATE TABLE countries (
    code INT PRIMARY KEY,
    name VARCHAR(20) UNIQUE,
    continent_name VARCHAR(20) NOT NULL
);

CREATE TABLE users (
    id INT PRIMARY KEY,
    full_name VARCHAR(20),
    email VARCHAR(20) UNIQUE,
    gender CHAR(1) CHECK (gender='m' or gender='f'),
    date_of_birth VARCHAR(15),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP,
    country_code INT REFERENCES countries(code)
);

CREATE TABLE orders (
    id INT PRIMARY KEY,
    user_id INT REFERENCES users(id),
    status VARCHAR(6) CHECK (status='start' or status='finish'),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE products (
    id INT PRIMARY KEY,
    name VARCHAR(10) NOT NULL,
    price INT DEFAULT 0,
    status VARCHAR(10) CHECK (status='valid' or status='expired'),
    created_at DATETIME DEFAULT CURRENT_TIMESTAMP
);

CREATE TABLE order_products (
    order_id INT REFERENCES orders(id),
    product_id INT REFERENCES products(id),
    quantity INT DEFAULT 0
);

INSERT INTO countries VALUES (1, 'Saudi Arabia', 'Asia');

INSERT INTO users (id, full_name, email, gender, date_of_birth, country_code)
VALUES (1, 'Basem Alharbi', 'basem@gmail.com', 'm', '2002-09-22', 1);

INSERT INTO orders (id, user_id, status) VALUES (1, 1, 'start');

INSERT INTO products (id, name, price, status) VALUES (1, 'iPhone 18', 5000, 'valid');
INSERT INTO products (id, name, price, status) VALUES (2, 'Laptop', 4000, 'valid');

INSERT INTO order_products VALUES (1, 1, 1);

UPDATE countries SET name='Japan' WHERE code=1;

DELETE FROM products WHERE name='Laptop';