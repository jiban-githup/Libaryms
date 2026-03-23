-- ============================================================
-- Library Management System — Database Schema
-- Run this in MySQL before deploying the application
-- ============================================================

CREATE DATABASE IF NOT EXISTS library_db;
USE library_db;

-- -----------------------------------------------
-- Books table
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS books (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    title       VARCHAR(255) NOT NULL,
    author      VARCHAR(255) NOT NULL,
    isbn        VARCHAR(20)  UNIQUE,
    category    VARCHAR(100),
    quantity    INT          NOT NULL DEFAULT 1,
    available   INT          NOT NULL DEFAULT 1,
    added_date  TIMESTAMP    DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------
-- Members table
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS members (
    id          INT AUTO_INCREMENT PRIMARY KEY,
    name        VARCHAR(150) NOT NULL,
    email       VARCHAR(150) UNIQUE NOT NULL,
    phone       VARCHAR(20),
    address     TEXT,
    join_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- -----------------------------------------------
-- Borrow Records table
-- -----------------------------------------------
CREATE TABLE IF NOT EXISTS borrow_records (
    id           INT AUTO_INCREMENT PRIMARY KEY,
    book_id      INT NOT NULL,
    member_id    INT NOT NULL,
    issue_date   TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    due_date     DATE NOT NULL,
    return_date  TIMESTAMP NULL,
    status       ENUM('ISSUED','RETURNED') DEFAULT 'ISSUED',
    FOREIGN KEY (book_id)   REFERENCES books(id),
    FOREIGN KEY (member_id) REFERENCES members(id)
);

-- -----------------------------------------------
-- Sample seed data
-- -----------------------------------------------
INSERT INTO books (title, author, isbn, category, quantity, available) VALUES
('The Great Gatsby',       'F. Scott Fitzgerald', '9780743273565', 'Fiction',   3, 3),
('Clean Code',             'Robert C. Martin',    '9780132350884', 'Technology',5, 5),
('To Kill a Mockingbird',  'Harper Lee',           '9780061935466', 'Fiction',   2, 2),
('Introduction to Algorithms','Cormen et al.',    '9780262033848', 'Technology',4, 4),
('1984',                   'George Orwell',        '9780451524935', 'Fiction',   3, 3);

INSERT INTO members (name, email, phone, address) VALUES
('Alice Johnson',  'alice@example.com',  '555-1001', '123 Maple St'),
('Bob Smith',      'bob@example.com',    '555-1002', '456 Oak Ave'),
('Carol Williams', 'carol@example.com',  '555-1003', '789 Pine Rd');
