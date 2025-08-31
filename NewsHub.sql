

-- Database create
CREATE DATABASE IF NOT EXISTS NewsHub;
USE NewsHub;

------------------------------------------------------
-- Users Table (Login/Signup)
------------------------------------------------------
CREATE TABLE users (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(150) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

------------------------------------------------------
-- Categories Table
------------------------------------------------------
CREATE TABLE categories (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) UNIQUE NOT NULL,
    description TEXT,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

------------------------------------------------------
-- News Table
------------------------------------------------------
CREATE TABLE news (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    title VARCHAR(255) NOT NULL,
    content TEXT DEFAULT NULL,
    author VARCHAR(100),
      image_url VARCHAR(1000),
    user_id BIGINT NULL,
    FOREIGN KEY (user_id) REFERENCES users(id),
    category_id BIGINT,
    published_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (category_id) REFERENCES categories(id) ON DELETE SET NULL
);

------------------------------------------------------
-- Notes Table (User news pe note add kar sake)
------------------------------------------------------
CREATE TABLE notes (
    id BIGINT AUTO_INCREMENT PRIMARY KEY,
    user_id BIGINT NOT NULL,
    news_id BIGINT NOT NULL,
    note_text TEXT NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE,
    FOREIGN KEY (news_id) REFERENCES news(id) ON DELETE CASCADE
);
SELECT * FROM users;
SELECT * FROM categories;
SELECT * FROM news;
SELECT * FROM notes;
SELECT *FROM news_views;
DROP DATABASE NewsHub;













