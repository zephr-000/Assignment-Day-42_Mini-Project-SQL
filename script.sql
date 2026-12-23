# DDL
CREATE DATABASE marketplace;

CREATE TABLE users (
    id INT UNSIGNED AUTO_INCREMENT,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT NULL
        ON UPDATE CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    CONSTRAINT uq_email_users
        UNIQUE (email)
);

CREATE TABLE orders (
    id INT UNSIGNED AUTO_INCREMENT,
    user_id INT UNSIGNED NOT NULL,
    total BIGINT UNSIGNED NOT NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (id),
    CONSTRAINT fk_orders_users
        FOREIGN KEY (user_id) REFERENCES users(id)
);

CREATE TABLE categories (
    id INT UNSIGNED AUTO_INCREMENT,
    category_name VARCHAR(100) NOT NULL,

    PRIMARY KEY (id)
);

CREATE TABLE products (
    id INT UNSIGNED AUTO_INCREMENT,
    category_id INT UNSIGNED NOT NULL,
    product_name VARCHAR(100) NOT NULL,
    description TEXT,
    price BIGINT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL DEFAULT 0,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    updated_at TIMESTAMP DEFAULT NULL
        ON UPDATE CURRENT_TIMESTAMP,
    deleted_at TIMESTAMP,

    PRIMARY KEY (id),
    CONSTRAINT fk_products_categories
        FOREIGN KEY (category_id) REFERENCES categories(id),
    INDEX idx_category_price (category_id, price)
);

CREATE TABLE order_details (
    id INT UNSIGNED AUTO_INCREMENT,
    order_id INT UNSIGNED NOT NULL,
    product_id INT UNSIGNED NOT NULL,
    price BIGINT UNSIGNED NOT NULL,
    quantity INT UNSIGNED NOT NULL,

    PRIMARY KEY (id),
    CONSTRAINT fk_order_details_orders
        FOREIGN KEY (order_id) REFERENCES orders(id),
    CONSTRAINT fk_order_details_products
        FOREIGN KEY (product_id) REFERENCES products(id)
);

# SEEDER
INSERT INTO users (name, email, created_at)
VALUES
    ('Andi Pratama', 'andi.pratama@gmail.com', '2026-07-12 09:15:23'),
    ('Budi Santoso', 'budi.santoso@gmail.com', '2026-07-25 14:32:10'),
    ('Citra Maharani', 'citra.maharani@gmail.com', '2026-08-03 11:45:32'),
    ('Dewi Anggraini', 'dewi.anggraini@gmail.com', '2026-08-19 16:20:45'),
    ('Eko Saputra', 'eko.saputra@gmail.com', '2026-09-07 08:12:19'),
    ('Fajar Ramadhan', 'fajar.ramadhan@gmail.com', '2026-09-28 19:35:41'),
    ('Gita Permata', 'gita.permata@gmail.com', '2026-10-14 10:05:17'),
    ('Hendra Wijaya', 'hendra.wijaya@gmail.com', '2026-11-02 13:48:56'),
    ('Intan Puspita', 'intan.puspita@gmail.com', '2026-11-21 17:22:08'),
    ('Joko Firmansyah', 'joko.firmansyah@gmail.com', '2026-12-15 20:11:34'),
    ('Kevin Saputra', 'kevin.saputra@gmail.com', '2026-12-16 09:15:20'),
    ('Nadia Putri', 'nadia.putri@gmail.com', '2026-12-17 11:30:45'),
    ('Rizky Maulana', 'rizky.maulana@gmail.com', '2026-12-18 14:22:10'),
    ('Salsa Amelia', 'salsa.amelia@gmail.com', '2026-12-19 16:45:32'),
    ('Dimas Prakoso', 'dimas.prakoso@gmail.com', '2026-12-20 19:10:15');

INSERT INTO categories (category_name)
VALUES
    ('T-Shirts'),
    ('Shirts'),
    ('Jackets'),
    ('Pants'),
    ('Shorts'),
    ('Accessories'),
    ('Footwear'),
    ('Bags'),
    ('Headwear'),
    ('Belts');

INSERT INTO products
    (category_id, product_name, description, price, quantity, created_at)
VALUES
    -- T-Shirts
    (1, 'Basic Cotton T-Shirt',
        'Regular fit cotton t-shirt',
        35000, 50, '2026-07-15 10:20:00'),

    (1, 'Oversized T-Shirt',
        'Oversized cotton t-shirt',
        75000, 35, '2026-07-20 14:35:00'),

    (1, 'Graphic T-Shirt',
        'Cotton t-shirt with printed graphic',
        125000, 20, '2026-08-05 09:15:00'),

    (1, 'Polo T-Shirt',
        'Classic pique polo shirt',
        185000, 15, '2026-08-12 16:40:00'),

    (1, 'Long Sleeve T-Shirt',
        'Long sleeve cotton t-shirt',
        55000, 0, '2026-09-03 11:25:00'),

    -- Shirts
    (2, 'Oxford Shirt',
        'Long sleeve oxford button-down shirt',
        225000, 18, '2026-07-18 08:30:00'),

    (2, 'Flannel Shirt',
        'Casual plaid flannel shirt',
        175000, 25, '2026-08-22 12:10:00'),

    (2, 'Linen Shirt',
        'Lightweight linen casual shirt',
        275000, 12, '2026-09-15 15:45:00'),

    (2, 'Denim Shirt',
        'Classic denim button-up shirt',
        195000, 0, '2026-11-05 10:00:00'),

    -- Jackets
    (3, 'Denim Jacket',
        'Classic blue denim jacket',
        399000, 10, '2026-07-25 09:40:00'),

    (3, 'Bomber Jacket',
        'Lightweight casual bomber jacket',
        459000, 8, '2026-08-18 14:20:00'),

    (3, 'Hooded Jacket',
        'Casual hooded zip-up jacket',
        349000, 14, '2026-10-02 11:15:00'),

    -- Pants
    (4, 'Slim Fit Jeans',
        'Slim fit denim jeans',
        299000, 20, '2026-08-08 07:50:00'),

    (4, 'Regular Fit Jeans',
        'Classic regular fit denim jeans',
        279000, 16, '2026-09-20 17:25:00'),

    (4, 'Chino Pants',
        'Slim fit chino trousers',
        249000, 30, '2026-10-25 12:45:00'),

    (4, 'Cargo Pants',
        'Relaxed fit cargo trousers',
        329000, 0, '2026-11-18 16:30:00'),

    -- Shorts
    (5, 'Denim Shorts',
        'Casual denim shorts',
        95000, 22, '2026-07-30 13:15:00'),

    (5, 'Chino Shorts',
        'Casual chino shorts',
        145000, 28, '2026-09-12 10:35:00'),

    (5, 'Cargo Shorts',
        'Multi-pocket cargo shorts',
        185000, 12, '2026-10-10 13:50:00'),

    (5, 'Sport Shorts',
        'Lightweight everyday sport shorts',
        45000, 0, '2026-12-10 15:55:00');

INSERT INTO orders (user_id, total, created_at)
VALUES
    (1, 385000, '2026-12-11 09:14:22'),
    (1, 374000, '2026-12-11 13:42:08'),
    (1, 515000, '2026-12-12 10:05:31'),
    (1, 345000, '2026-12-12 19:27:45'),
    (1, 584000, '2026-12-13 08:51:16'),

    (2, 554000, '2026-12-13 15:33:09'),
    (2, 319000, '2026-12-14 11:18:52'),
    (2, 644000, '2026-12-14 20:06:37'),
    (2, 230000, '2026-12-15 09:42:11'),

    (3, 499000, '2026-12-15 14:25:56'),
    (3, 444000, '2026-12-16 10:37:18'),
    (3, 380000, '2026-12-16 18:49:03'),

    (5, 554000, '2026-12-17 08:16:44'),
    (5, 215000, '2026-12-17 12:58:29'),
    (5, 589000, '2026-12-17 21:11:05'),
    (5, 314000, '2026-12-18 09:33:47'),
    (5, 600000, '2026-12-18 16:20:14'),
    (5, 734000, '2026-12-18 19:45:38'),

    (6, 553000, '2026-12-19 10:12:06'),
    (6, 534000, '2026-12-19 17:36:51'),

    (7, 484000, '2026-12-20 08:55:19'),
    (7, 515000, '2026-12-20 13:24:40'),
    (7, 474000, '2026-12-20 18:02:33'),
    (7, 604000, '2026-12-21 09:47:12'),

    (8, 220000, '2026-12-21 15:16:58'),

    (9, 494000, '2026-12-21 20:31:44'),
    (9, 474000, '2026-12-22 08:09:27'),
    (9, 395000, '2026-12-22 11:53:16'),

    (10, 474000, '2026-12-22 14:38:05'),
    (10, 719000, '2026-12-22 19:22:49');

INSERT INTO order_details
    (order_id, product_id, price, quantity)
VALUES
    -- Order 1
    (1, 1, 35000, 1),
    (1, 7, 175000, 2),

    -- Order 2
    (2, 2, 75000, 1),
    (2, 13, 299000, 1),

    -- Order 3
    (3, 6, 225000, 1),
    (3, 18, 145000, 2),

    -- Order 4
    (4, 3, 125000, 2),
    (4, 17, 95000, 1),

    -- Order 5
    (5, 10, 399000, 1),
    (5, 4, 185000, 1),

    -- Order 6
    (6, 8, 275000, 1),
    (6, 14, 279000, 1),

    -- Order 7
    (7, 1, 35000, 2),
    (7, 15, 249000, 1),

    -- Order 8
    (8, 11, 459000, 1),
    (8, 19, 185000, 1),

    -- Order 9
    (9, 5, 55000, 1),
    (9, 7, 175000, 1),

    -- Order 10
    (10, 12, 349000, 1),
    (10, 2, 75000, 2),

    -- Order 11
    (11, 13, 299000, 1),
    (11, 18, 145000, 1),

    -- Order 12
    (12, 9, 195000, 1),
    (12, 4, 185000, 1),

    -- Order 13
    (13, 16, 329000, 1),
    (13, 6, 225000, 1),

    -- Order 14
    (14, 3, 125000, 1),
    (14, 20, 45000, 2),

    -- Order 15
    (15, 10, 399000, 1),
    (15, 17, 95000, 2),

    -- Order 16
    (16, 14, 279000, 1),
    (16, 1, 35000, 1),

    -- Order 17
    (17, 7, 175000, 3),
    (17, 2, 75000, 1),

    -- Order 18
    (18, 11, 459000, 1),
    (18, 8, 275000, 1),

    -- Order 19
    (19, 15, 249000, 2),
    (19, 5, 55000, 1),

    -- Order 20
    (20, 19, 185000, 1),
    (20, 12, 349000, 1),

    -- Order 21
    (21, 4, 185000, 1),
    (21, 13, 299000, 1),

    -- Order 22
    (22, 18, 145000, 2),
    (22, 6, 225000, 1),

    -- Order 23
    (23, 2, 75000, 1),
    (23, 10, 399000, 1),

    -- Order 24
    (24, 8, 275000, 1),
    (24, 16, 329000, 1),

    -- Order 25
    (25, 17, 95000, 1),
    (25, 3, 125000, 1),

    -- Order 26
    (26, 1, 35000, 1),
    (26, 11, 459000, 1),

    -- Order 27
    (27, 14, 279000, 1),
    (27, 9, 195000, 1),

    -- Order 28
    (28, 20, 45000, 1),
    (28, 7, 175000, 2),

    -- Order 29
    (29, 6, 225000, 1),
    (29, 15, 249000, 1),

    -- Order 30
    (30, 12, 349000, 1),
    (30, 19, 185000, 2);

# SQL Fundamentals
-- Seluruh produk dari tabel
SELECT * FROM products;

-- Nama dan harga produk saja
SELECT product_name, price FROM products;

-- Produk dengan harga antara 50.000 sampai 200.000
SELECT product_name, price, quantity FROM products
WHERE price BETWEEN 50000 AND 200000;

-- Produk dengan stok 0 ATAU harga di atas 500.000
SELECT id, product_name, quantity, price FROM products
WHERE quantity = 0 OR price > 500000;

-- 5 produk dengan harga tertinggi
SELECT product_name, price FROM products
ORDER BY price DESC
LIMIT 5;

# Aggregate & Conditional Logic
-- Total user yang terdaftar
SELECT COUNT(*) AS registered_users
FROM users;

-- Total produk yang tersedia
SELECT COUNT(*) AS products_available
FROM products
WHERE quantity > 0;

-- Jumlah produk per kategori
SELECT c.category_name, COUNT(*) AS total
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
GROUP BY c.category_name;

-- Rata-rata harga produk per kategori
SELECT c.category_name, ROUND(AVG(p.price), 1) AS average_price
FROM products p
LEFT JOIN categories c on c.id = p.category_id
GROUP BY c.id
ORDER BY average_price DESC;

-- Kategori yang memiliki lebih dari 3 produk
SELECT c.category_name, COUNT(*) AS total
FROM products p
LEFT JOIN categories c ON c.id = p.category_id
GROUP BY c.category_name
HAVING total > 3;

# Join Statements
-- Daftar produk beserta nama kategorinya
SELECT p.product_name, c.category_name
FROM products p
JOIN categories c ON c.id = p.category_id;

-- Semua kategori meskipun belum memiliki produk
SELECT c.category_name, COUNT(p.category_id) AS total
FROM categories c
LEFT JOIN products p ON p.category_id = c.id
GROUP BY c.id
ORDER BY total DESC;

-- Semua user meskipun belum pernah membeli produk
SELECT u.name, COUNT(o.user_id) AS total
FROM users u
LEFT JOIN orders o ON u.id = o.user_id
GROUP BY u.id
ORDER BY total DESC;

-- Daftar order beserta nama user yang memesan
SELECT o.*, u.name AS buyer
FROM orders o
JOIN users u ON u.id = o.user_id;