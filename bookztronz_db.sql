-- ============================================================
--  Bookztronz Online Book Store — Database
--  Developer: Madhankumar M
--  Database: MySQL
-- ============================================================

CREATE DATABASE IF NOT EXISTS bookztronz_db;
USE bookztronz_db;

-- ============================================================
-- TABLE 1: users
-- ============================================================
CREATE TABLE IF NOT EXISTS users (
  id         INT PRIMARY KEY AUTO_INCREMENT,
  name       VARCHAR(100)  NOT NULL,
  email      VARCHAR(100)  UNIQUE NOT NULL,
  password   VARCHAR(255)  NOT NULL,
  created_at TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE 2: books
-- ============================================================
CREATE TABLE IF NOT EXISTS books (
  id         INT PRIMARY KEY AUTO_INCREMENT,
  title      VARCHAR(200)  NOT NULL,
  author     VARCHAR(100)  NOT NULL,
  category   VARCHAR(50),
  price      DECIMAL(10,2) NOT NULL,
  stock      INT           DEFAULT 0,
  cover_icon VARCHAR(10),
  added_at   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP
);

-- ============================================================
-- TABLE 3: orders
-- ============================================================
CREATE TABLE IF NOT EXISTS orders (
  id           INT PRIMARY KEY AUTO_INCREMENT,
  user_id      INT           NOT NULL,
  total_amount DECIMAL(10,2) NOT NULL,
  status       ENUM('Pending', 'Confirmed', 'Shipped', 'Delivered', 'Cancelled') DEFAULT 'Pending',
  created_at   TIMESTAMP     DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- ============================================================
-- TABLE 4: order_items
-- ============================================================
CREATE TABLE IF NOT EXISTS order_items (
  id        INT PRIMARY KEY AUTO_INCREMENT,
  order_id  INT           NOT NULL,
  book_id   INT           NOT NULL,
  quantity  INT           NOT NULL DEFAULT 1,
  price     DECIMAL(10,2) NOT NULL,
  FOREIGN KEY (order_id) REFERENCES orders(id)  ON DELETE CASCADE,
  FOREIGN KEY (book_id)  REFERENCES books(id)   ON DELETE CASCADE
);

-- ============================================================
-- SAMPLE DATA: users
-- ============================================================
INSERT INTO users (name, email, password) VALUES
('Madhankumar M',  'madhankumar0948@gmail.com', 'madhan@123'),
('Priya S',        'priya.s@gmail.com',          'priya@123'),
('Arjun R',        'arjun.r@gmail.com',           'arjun@123'),
('Divya K',        'divya.k@gmail.com',            'divya@123');

-- ============================================================
-- SAMPLE DATA: books (12 books across 6 categories)
-- ============================================================
INSERT INTO books (title, author, category, price, stock, cover_icon) VALUES
('The Great Gatsby',         'F. Scott Fitzgerald', 'Fiction',    299.00, 50,  '📘'),
('To Kill a Mockingbird',    'Harper Lee',           'Fiction',    349.00, 40,  '📗'),
('A Brief History of Time',  'Stephen Hawking',      'Science',    499.00, 30,  '🔭'),
('The Selfish Gene',         'Richard Dawkins',      'Science',    449.00, 25,  '🧬'),
('Clean Code',               'Robert C. Martin',     'Technology', 699.00, 60,  '💻'),
('The Pragmatic Programmer', 'David Thomas',         'Technology', 749.00, 45,  '⚙️'),
('Atomic Habits',            'James Clear',          'Self-Help',  399.00, 80,  '⚡'),
('The Power of Now',         'Eckhart Tolle',        'Self-Help',  349.00, 55,  '🌟'),
('Sapiens',                  'Yuval Noah Harari',    'History',    549.00, 35,  '🏛️'),
('The Silk Roads',           'Peter Frankopan',      'History',    499.00, 20,  '🗺️'),
('Steve Jobs',               'Walter Isaacson',      'Biography',  599.00, 30,  '👤'),
('Elon Musk',                'Ashlee Vance',         'Biography',  549.00, 40,  '🚀');

-- ============================================================
-- SAMPLE DATA: orders
-- ============================================================
INSERT INTO orders (user_id, total_amount, status) VALUES
(1, 998.00,  'Delivered'),
(2, 699.00,  'Shipped'),
(3, 1248.00, 'Confirmed'),
(4, 349.00,  'Pending');

-- ============================================================
-- SAMPLE DATA: order_items
-- ============================================================
INSERT INTO order_items (order_id, book_id, quantity, price) VALUES
(1, 1, 1, 299.00),
(1, 7, 1, 399.00),
(1, 8, 1, 300.00),
(2, 5, 1, 699.00),
(3, 5, 1, 699.00),
(3, 6, 1, 549.00),
(4, 2, 1, 349.00);

-- ============================================================
-- USEFUL SELECT QUERIES
-- ============================================================

-- View all books
-- SELECT * FROM books;

-- View all users (without password)
-- SELECT id, name, email, created_at FROM users;

-- View all orders with user details
-- SELECT
--   o.id           AS order_id,
--   u.name         AS customer_name,
--   u.email        AS customer_email,
--   o.total_amount AS total,
--   o.status       AS status,
--   o.created_at   AS ordered_on
-- FROM orders o
-- JOIN users u ON o.user_id = u.id
-- ORDER BY o.created_at DESC;

-- View full order details with book names
-- SELECT
--   o.id          AS order_id,
--   u.name        AS customer,
--   b.title       AS book_title,
--   b.author      AS author,
--   oi.quantity   AS qty,
--   oi.price      AS unit_price,
--   (oi.quantity * oi.price) AS subtotal,
--   o.status      AS order_status
-- FROM order_items oi
-- JOIN orders o ON oi.order_id = o.id
-- JOIN users  u ON o.user_id   = u.id
-- JOIN books  b ON oi.book_id  = b.id
-- ORDER BY o.id;

-- Books by category with count
-- SELECT category, COUNT(*) AS total_books, AVG(price) AS avg_price
-- FROM books
-- GROUP BY category
-- ORDER BY total_books DESC;

-- Top selling books
-- SELECT b.title, b.author, SUM(oi.quantity) AS total_sold
-- FROM order_items oi
-- JOIN books b ON oi.book_id = b.id
-- GROUP BY b.id
-- ORDER BY total_sold DESC;
