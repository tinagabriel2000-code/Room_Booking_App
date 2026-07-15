-- Create database
CREATE DATABASE room_booking;

-- Use database
USE room_booking;


-- =========================
-- USERS TABLE
-- =========================

CREATE TABLE users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    role ENUM('admin','customer') NOT NULL DEFAULT 'customer'
);


-- =========================
-- ROOMS TABLE
-- =========================

CREATE TABLE rooms (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    price DECIMAL(10,2) NOT NULL,
    status ENUM('available','occupied') NOT NULL DEFAULT 'available'
);


-- =========================
-- BOOKINGS TABLE
-- =========================

CREATE TABLE bookings (
    id INT AUTO_INCREMENT PRIMARY KEY,

    room_id INT NOT NULL,

    customer_id INT NOT NULL,

    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,


    -- Foreign Key to rooms table
    CONSTRAINT fk_booking_room
    FOREIGN KEY (room_id)
    REFERENCES rooms(id)
    ON DELETE CASCADE,


    -- Foreign Key to users table
    CONSTRAINT fk_booking_customer
    FOREIGN KEY (customer_id)
    REFERENCES users(id)
    ON DELETE CASCADE
);

