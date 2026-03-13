-- Color Hunt Game Database Setup
-- Run this script as MySQL root user

CREATE DATABASE IF NOT EXISTS colorhunt_db;
USE colorhunt_db;

-- Users table
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) UNIQUE NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
);

-- Scores table (with difficulty)
CREATE TABLE IF NOT EXISTS scores (
    id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    score INT NOT NULL,
    level INT NOT NULL,
    time_taken INT NOT NULL COMMENT 'in seconds',
    difficulty VARCHAR(10) NOT NULL DEFAULT 'Easy',
    played_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    FOREIGN KEY (user_id) REFERENCES users(id) ON DELETE CASCADE
);

-- If you already created the table without difficulty, run this:
-- ALTER TABLE scores ADD COLUMN IF NOT EXISTS difficulty VARCHAR(10) NOT NULL DEFAULT 'Easy';

-- Sample data
INSERT IGNORE INTO users (username, email, password) VALUES
('demo_user', 'demo@example.com', 'demo123'),
('player1', 'player1@example.com', 'pass123');

SELECT 'Database setup complete!' AS Status;
