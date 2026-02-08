-- Car Sales Performance & Customer Purchase Analysis
-- Seed Data

-- Insert customers across different regions
INSERT INTO customers (full_name, region, registration_date) VALUES 
('Alice Johnson', 'North', '2024-10-01'),
('Bob Smith', 'South', '2024-10-15'),
('Charlie Brown', 'East', '2024-11-05'),
('Diana Prince', 'West', '2024-11-20'),
('Edward Norton', 'North', '2024-12-01'),
('Fiona Gallagher', 'South', '2024-12-10'),
('George Miller', 'East', '2025-01-05'),
('Hannah Abbott', 'West', '2025-01-15'),
('Ian Wright', 'North', '2025-02-01'), -- No purchases
('Jenny Slate', 'South', '2025-02-10'); -- No purchases

-- Insert cars of different types
INSERT INTO cars (brand, model, car_type, price) VALUES
('Tesla', 'Model 3', 'Electric', 45000.00),
('Tesla', 'Model Y', 'Electric', 55000.00),
('Ford', 'F-150', 'Truck', 50000.00),
('Ford', 'Explorer', 'SUV', 48000.00),
('Toyota', 'Camry', 'Sedan', 30000.00),
('Toyota', 'RAV4', 'SUV', 35000.00),
('Honda', 'Civic', 'Sedan', 25000.00),
('Rivian', 'R1T', 'Electric', 75000.00),
('Chevrolet', 'Silverado', 'Truck', 52000.00),
('Mercedes-Benz', 'S-Class', 'Sedan', 110000.00); -- No sales

-- Insert car_sales transactions
INSERT INTO car_sales (customer_id, car_id, sale_date, quantity, total_amount) VALUES
-- October 2024
(1, 1, '2024-10-12', 1, 45000.00),
(2, 3, '2024-10-20', 1, 50000.00),
-- November 2024
(3, 2, '2024-11-10', 1, 55000.00),
(4, 5, '2024-11-25', 1, 30000.00),
(1, 4, '2024-11-28', 1, 48000.00),
-- December 2024
(5, 1, '2024-12-05', 1, 45000.00),
(6, 6, '2024-12-15', 1, 35000.00),
(3, 3, '2024-12-20', 1, 50000.00),
-- January 2025
(7, 2, '2025-01-10', 1, 55000.00),
(8, 7, '2025-01-22', 1, 25000.00),
(4, 8, '2025-01-25', 1, 75000.00),
-- February 2025
(1, 1, '2025-02-05', 1, 45000.00),
(2, 4, '2025-02-12', 1, 48000.00),
(3, 9, '2025-02-18', 1, 52000.00);
