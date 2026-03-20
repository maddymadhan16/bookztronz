# 📚 Bookztronz — Online Book Store

A full-stack e-commerce web application for browsing and purchasing books online.

## 🚀 Live Features

- 🔐 **User Authentication** — Register & Login with session management
- 📖 **100+ Book Listings** — Browse books across 6 categories
- 🔍 **Search & Filter** — Search by title/author, filter by category, sort by price
- 🛒 **Shopping Cart** — Add/remove books, update quantity, view total
- 📦 **Order Placement** — Complete checkout flow
- 📱 **Responsive Design** — Works on desktop and mobile

## 🛠️ Technologies Used

| Technology | Purpose |
|------------|---------|
| HTML5 | Structure & Markup |
| CSS3 | Styling & Responsive Layout |
| JavaScript (ES6+) | Frontend Logic & DOM Manipulation |
| MySQL | Database (users, books, orders) |
| Git & GitHub | Version Control |

## 📁 Project Structure

```
bookztronz/
├── index.html        # Home page
├── books.html        # All books with search & filter
├── cart.html         # Shopping cart
├── login.html        # Login & Register
├── css/
│   └── style.css     # Main stylesheet
├── js/
│   ├── books-data.js # Books dataset
│   └── main.js       # Shared utility functions
└── README.md
```

## 🗄️ Database Schema (MySQL)

```sql
-- Users Table
CREATE TABLE users (
  id INT PRIMARY KEY AUTO_INCREMENT,
  name VARCHAR(100) NOT NULL,
  email VARCHAR(100) UNIQUE NOT NULL,
  password VARCHAR(255) NOT NULL,
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Books Table
CREATE TABLE books (
  id INT PRIMARY KEY AUTO_INCREMENT,
  title VARCHAR(200) NOT NULL,
  author VARCHAR(100) NOT NULL,
  category VARCHAR(50),
  price DECIMAL(10,2),
  stock INT DEFAULT 0
);

-- Orders Table
CREATE TABLE orders (
  id INT PRIMARY KEY AUTO_INCREMENT,
  user_id INT,
  total_amount DECIMAL(10,2),
  status VARCHAR(20) DEFAULT 'pending',
  created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
  FOREIGN KEY (user_id) REFERENCES users(id)
);

-- Order Items Table
CREATE TABLE order_items (
  id INT PRIMARY KEY AUTO_INCREMENT,
  order_id INT,
  book_id INT,
  quantity INT,
  price DECIMAL(10,2),
  FOREIGN KEY (order_id) REFERENCES orders(id),
  FOREIGN KEY (book_id) REFERENCES books(id)
);
```

## ⚙️ How to Run

1. Clone the repository:
   ```bash
   git clone https://github.com/maddymadhan16/bookztronz.git
   ```
2. Open `index.html` in your browser — no server needed for the frontend.
3. For full backend: import the SQL schema above into MySQL Workbench.

## 👨‍💻 Developer

**Madhankumar M** — Full Stack Developer Intern  
📧 madhankumar0948@gmail.com  
🔗 [LinkedIn](https://linkedin.com/in/madhankumar-m) | [GitHub](https://github.com/maddymadhan16)
