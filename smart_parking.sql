-- SMART PARKING MANAGEMENT SYSTEM - MASTER DATABASE SCRIPT
SET FOREIGN_KEY_CHECKS = 0;
DROP DATABASE IF EXISTS smart_parking;
CREATE DATABASE smart_parking;
USE smart_parking;

-- 1. USERS TABLE
CREATE TABLE Users (
    user_id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL,
    email VARCHAR(100) UNIQUE NOT NULL,
    password VARCHAR(255) NOT NULL,
    role ENUM('user', 'admin') DEFAULT 'user'
);

-- 2. VEHICLES TABLE
CREATE TABLE Vehicles (
    vehicle_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    plate_number VARCHAR(20) UNIQUE NOT NULL,
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE
);

-- 3. SLOTS TABLE
CREATE TABLE Slots (
    slot_id INT AUTO_INCREMENT PRIMARY KEY,
    slot_number VARCHAR(10) UNIQUE NOT NULL,
    location_name VARCHAR(100) NOT NULL,
    price_per_hour DECIMAL(10, 2) NOT NULL,
    status ENUM('Available', 'Occupied', 'Maintenance') DEFAULT 'Available',
    lat DECIMAL(10, 8),
    lon DECIMAL(11, 8)
);

-- 4. BOOKINGS TABLE
CREATE TABLE Bookings (
    booking_id INT AUTO_INCREMENT PRIMARY KEY,
    user_id INT NOT NULL,
    slot_id INT NOT NULL,
    start_time DATETIME NOT NULL,
    end_time DATETIME NOT NULL,
    actual_exit_time DATETIME NULL,
    total_fee DECIMAL(10, 2) DEFAULT 0.00,
    booking_type ENUM('Online', 'Manual') DEFAULT 'Online',
    status ENUM('Active', 'Completed', 'Cancelled', 'Overstay', 'Upcoming') DEFAULT 'Upcoming',
    FOREIGN KEY (user_id) REFERENCES Users(user_id) ON DELETE CASCADE,
    FOREIGN KEY (slot_id) REFERENCES Slots(slot_id) ON DELETE CASCADE
);

-- 5. INSERT 24 SLOTS (6 per Hub)
INSERT INTO Slots (slot_number, location_name, price_per_hour, lat, lon) VALUES 
('C-01','Campus Hub',20,13.9615,75.5110),('C-02','Campus Hub',20,13.9615,75.5110),('C-03','Campus Hub',20,13.9615,75.5110),('C-04','Campus Hub',20,13.9615,75.5110),('C-05','Campus Hub',20,13.9615,75.5110),('C-06','Campus Hub',20,13.9615,75.5110),
('M-01','Mall Hub',60,13.9680,75.5150),('M-02','Mall Hub',60,13.9680,75.5150),('M-03','Mall Hub',60,13.9680,75.5150),('M-04','Mall Hub',60,13.9680,75.5150),('M-05','Mall Hub',60,13.9680,75.5150),('M-06','Mall Hub',60,13.9680,75.5150),
('S-01','Station Hub',40,13.9550,75.5050),('S-02','Station Hub',40,13.9550,75.5050),('S-03','Station Hub',40,13.9550,75.5050),('S-04','Station Hub',40,13.9550,75.5050),('S-05','Station Hub',40,13.9550,75.5050),('S-06','Station Hub',40,13.9550,75.5050),
('A-01','Airport Hub',100,13.9300,75.5400),('A-02','Airport Hub',100,13.9300,75.5400),('A-03','Airport Hub',100,13.9300,75.5400),('A-04','Airport Hub',100,13.9300,75.5400),('A-05','Airport Hub',100,13.9300,75.5400),('A-06','Airport Hub',100,13.9300,75.5400);

SET FOREIGN_KEY_CHECKS = 1;