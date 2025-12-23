CREATE DATABASE finance_tracker;
USE finance_tracker;

CREATE TABLE users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100),
    email VARCHAR(100) UNIQUE
);

CREATE TABLE categories (
    category_id INT AUTO_INCREMENT PRIMARY KEY,
    category_name VARCHAR(50)
);

CREATE TABLE income (
    income_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    amount DECIMAL(10,2),
    income_date DATE,
    source VARCHAR(100),
    FOREIGN KEY (user_id) REFERENCES users(user_id)
);

CREATE TABLE expenses (
    expense_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT,
    category_id INT,
    amount DECIMAL(10,2),
    expense_date DATE,
    description VARCHAR(200),
    FOREIGN KEY (user_id) REFERENCES users(user_id),
    FOREIGN KEY (category_id) REFERENCES categories(category_id)
);

INSERT INTO users (name, email) VALUES
('Rahul Sharma', 'rahul@gmail.com'),
('Anita Verma', 'anita@gmail.com');

INSERT INTO categories (category_name) VALUES
('Food'),
('Rent'),
('Transport'),
('Entertainment'),
('Shopping');

INSERT INTO income (user_id, amount, income_date, source) VALUES
(1, 50000, '2024-01-01', 'Salary'),
(1, 5000, '2024-01-10', 'Freelance'),
(2, 40000, '2024-01-01', 'Salary');

INSERT INTO expenses (user_id, category_id, amount, expense_date, description) VALUES
(1, 1, 3000, '2024-01-05', 'Food expenses'),
(1, 2, 15000, '2024-01-03', 'House rent'),
(1, 3, 2000, '2024-01-08', 'Transport'),
(1, 4, 1000, '2024-01-12', 'Movie'),
(2, 1, 2500, '2024-01-06', 'Groceries');

SELECT * FROM expenses;
SELECT e.expense_id, u.name, c.category_name, e.amount, e.expense_date
FROM expenses e
JOIN users u ON e.user_id = u.user_id
JOIN categories c ON e.category_id = c.category_id;

SELECT 
    u.name,
    MONTH(e.expense_date) AS month,
    SUM(e.amount) AS total_expense
FROM expenses e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.name, MONTH(e.expense_date);



SELECT 
    c.category_name,
    SUM(e.amount) AS total_spent
FROM expenses e
JOIN categories c ON e.category_id = c.category_id
GROUP BY c.category_name
ORDER BY total_spent DESC;

CREATE VIEW monthly_expense_report AS
SELECT 
    u.name,
    MONTH(e.expense_date) AS month,
    SUM(e.amount) AS total_expense
FROM expenses e
JOIN users u ON e.user_id = u.user_id
GROUP BY u.name, MONTH(e.expense_date);


SELECT * FROM monthly_expense_report;

SELECT 
    u.name,
    IFNULL(SUM(i.amount),0) AS total_income,
    IFNULL(SUM(e.amount),0) AS total_expense,
    IFNULL(SUM(i.amount),0) - IFNULL(SUM(e.amount),0) AS balance
FROM users u
LEFT JOIN income i ON u.user_id = i.user_id
LEFT JOIN expenses e ON u.user_id = e.user_id
GROUP BY u.name;




