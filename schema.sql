-- ============================================================
-- SQL Sales Data Analysis Project
-- File: schema.sql
-- Description: Table definitions for the sales database
-- ============================================================


-- ------------------------------------------------------------
-- Drop tables if they already exist (for clean re-runs)
-- ------------------------------------------------------------
DROP TABLE IF EXISTS orders;
DROP TABLE IF EXISTS products;
DROP TABLE IF EXISTS customers;


-- ------------------------------------------------------------
-- Table 1: customers
-- Stores unique customer information
-- ------------------------------------------------------------
CREATE TABLE customers (
    customer_id   VARCHAR(10)  NOT NULL,
    customer_name VARCHAR(100) NOT NULL,
    PRIMARY KEY (customer_id)
);


-- ------------------------------------------------------------
-- Table 2: products
-- Stores product catalog with category and unit price
-- ------------------------------------------------------------
CREATE TABLE products (
    product_id   INT          NOT NULL AUTO_INCREMENT,
    product_name VARCHAR(100) NOT NULL,
    category     VARCHAR(50)  NOT NULL,
    unit_price   DECIMAL(10, 2) NOT NULL,
    PRIMARY KEY (product_id)
);


-- ------------------------------------------------------------
-- Table 3: orders
-- Stores each sales transaction; links customers and products
-- ------------------------------------------------------------
CREATE TABLE orders (
    order_id    INT          NOT NULL,
    customer_id VARCHAR(10)  NOT NULL,
    product_id  INT          NOT NULL,
    quantity    INT          NOT NULL,
    sales       DECIMAL(10, 2) NOT NULL,
    order_date  DATE         NOT NULL,
    PRIMARY KEY (order_id),
    FOREIGN KEY (customer_id) REFERENCES customers (customer_id),
    FOREIGN KEY (product_id)  REFERENCES products  (product_id)
);


-- ============================================================
-- Sample Data — Customers
-- ============================================================
INSERT INTO customers (customer_id, customer_name) VALUES
('C001', 'Alice Johnson'),
('C002', 'Bob Smith'),
('C003', 'Carol White'),
('C004', 'David Brown'),
('C005', 'Emma Davis'),
('C006', 'Frank Miller'),
('C007', 'Grace Lee'),
('C008', 'Henry Wilson'),
('C009', 'Isla Thomas'),
('C010', 'Jack Harris');


-- ============================================================
-- Sample Data — Products
-- ============================================================
INSERT INTO products (product_name, category, unit_price) VALUES
('Wireless Mouse',              'Electronics', 29.99),
('Office Chair',                'Furniture',   249.99),
('Notebook Pack',               'Stationery',  14.99),
('USB-C Hub',                   'Electronics', 49.99),
('Standing Desk',               'Furniture',   399.99),
('Ballpoint Pens',              'Stationery',  8.99),
('Mechanical Keyboard',         'Electronics', 89.99),
('Bookshelf',                   'Furniture',   149.99),
('Sticky Notes',                'Stationery',  6.99),
('Monitor Stand',               'Electronics', 39.99),
('Laptop Stand',                'Electronics', 59.99),
('File Cabinet',                'Furniture',   199.99),
('Webcam',                      'Electronics', 79.99),
('Desk Lamp',                   'Furniture',   34.99),
('Highlighters',                'Stationery',  11.99),
('Bluetooth Speaker',           'Electronics', 69.99),
('Printer Paper',               'Stationery',  22.99),
('Ergonomic Chair',             'Furniture',   329.99),
('External SSD',                'Electronics', 109.99),
('Whiteboard',                  'Stationery',  44.99),
('Gaming Headset',              'Electronics', 99.99),
('Pen Holder',                  'Stationery',  9.99),
('Bookcase',                    'Furniture',   179.99),
('Wireless Charger',            'Electronics', 34.99),
('Index Cards',                 'Stationery',  5.99),
('Coffee Table',                'Furniture',   219.99),
('Noise Cancelling Headphones', 'Electronics', 149.99),
('Label Maker',                 'Stationery',  29.99),
('Smart Plug',                  'Electronics', 19.99),
('Lounge Chair',                'Furniture',   289.99);


-- ============================================================
-- Sample Data — Orders
-- ============================================================
INSERT INTO orders (order_id, customer_id, product_id, quantity, sales, order_date) VALUES
(1001, 'C001', 1,  2, 29.99,  '2024-01-05'),
(1002, 'C002', 2,  1, 249.99, '2024-01-08'),
(1003, 'C003', 3,  5, 14.99,  '2024-01-10'),
(1004, 'C001', 4,  1, 49.99,  '2024-01-15'),
(1005, 'C004', 5,  1, 399.99, '2024-01-18'),
(1006, 'C005', 6,  3, 8.99,   '2024-01-22'),
(1007, 'C002', 7,  1, 89.99,  '2024-02-01'),
(1008, 'C006', 8,  1, 149.99, '2024-02-05'),
(1009, 'C003', 9,  4, 6.99,   '2024-02-07'),
(1010, 'C007', 10, 2, 39.99,  '2024-02-10'),
(1011, 'C004', 11, 1, 59.99,  '2024-02-14'),
(1012, 'C005', 12, 1, 199.99, '2024-02-19'),
(1013, 'C008', 13, 1, 79.99,  '2024-02-22'),
(1014, 'C001', 14, 2, 34.99,  '2024-03-02'),
(1015, 'C009', 15, 3, 11.99,  '2024-03-05'),
(1016, 'C006', 16, 1, 69.99,  '2024-03-09'),
(1017, 'C007', 17, 6, 22.99,  '2024-03-13'),
(1018, 'C010', 18, 1, 329.99, '2024-03-17'),
(1019, 'C002', 19, 1, 109.99, '2024-03-20'),
(1020, 'C008', 20, 1, 44.99,  '2024-03-25'),
(1021, 'C009', 21, 1, 99.99,  '2024-04-01'),
(1022, 'C010', 22, 2, 9.99,   '2024-04-04'),
(1023, 'C003', 23, 1, 179.99, '2024-04-08'),
(1024, 'C004', 24, 3, 34.99,  '2024-04-11'),
(1025, 'C005', 25, 5, 5.99,   '2024-04-15'),
(1026, 'C007', 26, 1, 219.99, '2024-04-18'),
(1027, 'C001', 27, 1, 149.99, '2024-04-22'),
(1028, 'C006', 28, 1, 29.99,  '2024-04-26'),
(1029, 'C010', 29, 4, 19.99,  '2024-05-02'),
(1030, 'C009', 30, 1, 289.99, '2024-05-07');
