CREATE DATABASE IF NOT EXISTS foundry_db CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE foundry_db;
CREATE TABLE IF NOT EXISTS users (
 id INT AUTO_INCREMENT PRIMARY KEY,
 full_name VARCHAR(100) NOT NULL,
 email VARCHAR(150) NOT NULL UNIQUE,
 password VARCHAR(255) NULL,
 google_id VARCHAR(255) NULL UNIQUE,
 role ENUM('admin','staff','student') NOT NULL DEFAULT 'student',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);
CREATE TABLE IF NOT EXISTS items (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NOT NULL,
 item_name VARCHAR(150) NOT NULL,
 description TEXT,
 category VARCHAR(100),
 location VARCHAR(150),
 item_type ENUM('lost','found') NOT NULL,
 item_image VARCHAR(255) NULL,
 status ENUM('pending','approved','rejected','claimed') NOT NULL DEFAULT 'pending',
 admin_remarks TEXT NULL,
 date_reported DATE NOT NULL,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS claims (
 id INT AUTO_INCREMENT PRIMARY KEY,
 item_id INT NOT NULL,
 claimant_id INT NOT NULL,
 claim_message TEXT,
 status ENUM('pending','approved','rejected') DEFAULT 'pending',
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (item_id) REFERENCES items(id) ON DELETE CASCADE,
 FOREIGN KEY (claimant_id) REFERENCES users(id) ON DELETE CASCADE
);
CREATE TABLE IF NOT EXISTS notifications (
 id INT AUTO_INCREMENT PRIMARY KEY,
 user_id INT NOT NULL,
 message VARCHAR(255) NOT NULL,
 is_read BOOLEAN DEFAULT FALSE,
 created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
 FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);
