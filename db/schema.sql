CREATE DATABASE IF NOT EXISTS tracking;
USE tracking;

CREATE TABLE users (
    user_id INT PRIMARY KEY AUTO_INCREMENT,
    name VARCHAR(100),
    phone VARCHAR(20),
    role ENUM('driver','passenger','admin')
);

CREATE TABLE vehicles (
    vehicle_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_number VARCHAR(50),
    model VARCHAR(50),
    driver_id INT,
    FOREIGN KEY (driver_id) REFERENCES users(user_id)
);

CREATE TABLE trips (
    trip_id INT PRIMARY KEY AUTO_INCREMENT,
    vehicle_id INT,
    start_time DATETIME,
    end_time DATETIME,
    start_location VARCHAR(100),
    end_location VARCHAR(100),
    FOREIGN KEY (vehicle_id) REFERENCES vehicles(vehicle_id)
);

CREATE TABLE gps_logs (
    log_id BIGINT PRIMARY KEY AUTO_INCREMENT,
    trip_id INT,
    latitude DECIMAL(10,6),
    longitude DECIMAL(10,6),
    speed FLOAT,
    timestamp DATETIME,
    FOREIGN KEY (trip_id) REFERENCES trips(trip_id)
);

CREATE INDEX idx_trip_time ON gps_logs(trip_id, timestamp);