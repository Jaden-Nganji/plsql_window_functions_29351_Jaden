-- Car Sales Performance & Customer Purchase Analysis
-- Database Schema Design

CREATE DATABASE IF NOT EXISTS car_sales_db;
USE car_sales_db;

-- Create customers table
CREATE TABLE customers (
    customer_id INT AUTO_INCREMENT PRIMARY KEY,
    full_name VARCHAR(100) NOT NULL,
    region VARCHAR(50) NOT NULL,
    registration_date DATE NOT NULL
);

-- Create cars table
CREATE TABLE cars (
    car_id INT AUTO_INCREMENT PRIMARY KEY,
    brand VARCHAR(50) NOT NULL,
    model VARCHAR(50) NOT NULL,
    car_type ENUM('SUV', 'Sedan', 'Truck', 'Electric') NOT NULL,
    price DECIMAL(12, 2) NOT NULL
);

-- Create car_sales table
CREATE TABLE car_sales (
    sale_id INT AUTO_INCREMENT PRIMARY KEY,
    customer_id INT,
    car_id INT,
    sale_date DATE NOT NULL,
    quantity INT NOT NULL,
    total_amount DECIMAL(15, 2) NOT NULL,
    FOREIGN KEY (customer_id) REFERENCES customers(customer_id) ON DELETE CASCADE,
    FOREIGN KEY (car_id) REFERENCES cars(car_id) ON DELETE CASCADE
);
