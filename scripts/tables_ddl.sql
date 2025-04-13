CREATE SCHEMA IF NOT EXISTS Shop;

CREATE TABLE IF NOT EXISTS Shop.Users (
    user_id SERIAL PRIMARY KEY,
    first_name VARCHAR(100) NOT NULL,
    last_name VARCHAR(100) NOT NULL,
    email VARCHAR(255) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    phone_number VARCHAR(20) UNIQUE,
    address TEXT,
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS Shop.Categories (
    category_id SERIAL PRIMARY KEY,
    category_name VARCHAR(255) UNIQUE NOT NULL
);

CREATE TABLE IF NOT EXISTS Shop.Products (
    product_id SERIAL PRIMARY KEY,
    name VARCHAR(255) NOT NULL,
    description TEXT,
    price DECIMAL(10, 2) NOT NULL,
    stock INTEGER DEFAULT 0,
    category_id INTEGER REFERENCES Shop.Categories(category_id),
    created_at TIMESTAMP DEFAULT now()
);

CREATE TABLE IF NOT EXISTS Shop.ProductPrices (
    price_id SERIAL PRIMARY KEY,
    product_id INTEGER REFERENCES Shop.Products(product_id),
    price DECIMAL(10,2) NOT NULL,
    history_dttm TIMESTAMP NOT NULL
);

CREATE TABLE IF NOT EXISTS Shop.Orders (
    order_id SERIAL PRIMARY KEY,
    user_id INTEGER REFERENCES Shop.Users(user_id),
    order_date TIMESTAMP DEFAULT now(),
    status VARCHAR(50) DEFAULT 'В обработке',
    total_amount DECIMAL(10, 2) NOT NULL
);

CREATE TABLE IF NOT EXISTS Shop.OrderItems (
    order_item_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES Shop.Orders(order_id) ON DELETE CASCADE,
    product_id INTEGER REFERENCES Shop.Products(product_id),
    quantity INTEGER NOT NULL,
    price_at_order DECIMAL(10,2) NOT NULL
);

CREATE TABLE IF NOT EXISTS Shop.Payments (
    payment_id SERIAL PRIMARY KEY,
    order_id INTEGER REFERENCES Shop.Orders(order_id),
    amount DECIMAL(10,2) NOT NULL,
    payment_date TIMESTAMP DEFAULT now(),
    payment_method VARCHAR(50) NOT NULL,
    payment_status VARCHAR(50) DEFAULT 'В обработке'
);





	




