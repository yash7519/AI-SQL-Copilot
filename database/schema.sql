CREATE TABLE customer (
    custmer_id INTEGER PRIMARY KEY,
    name TEXT NOT NULL,
    email TEXT UNIQUE,
    city TEXT,
    country TEXT,
    signup_date DATE
);

CREATE TABLE products (
    product_id INTEGER PRIMARY KEY,
    product_name TEXT NOT NULL,
    category TEXT,
    price REAL   
);

CREATE TABLE order_items (
    order_id INTEGER PRIMARY KEYS,
    customer_id INTEGER,
    order_date DATE,
    status TEXT,
    FOREIGN KEY(cudtomer_id) REFERENCES customers(customer_id)
);

CREATE TABLE order_items (
    order_items_id INTEGER PRIMARY KEY,
    order_id INTEGER,
    product_id INTEGER,
    quantity INTEGER,
    total_price REAL,
    FOREIGN KEY(order_id) REFERENCES orders(order_id)
    FOREIGN KEY(product_id) REFERENCES products(product_id)
);