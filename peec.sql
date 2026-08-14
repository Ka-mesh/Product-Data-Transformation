create database project;
use project;

CREATE TABLE ProductData 
(
    ProductID INT IDENTITY(1,1),
    ProductDetails VARCHAR(100),
    Price VARCHAR(20),
    Quantity VARCHAR(20),
    ProductDate VARCHAR(20)
);

INSERT INTO ProductData
(ProductDetails, Price, Quantity, ProductDate)
VALUES
('Laptop-Dell-Electronics', '75000', '5', '2026-08-01'),
('Phone-Samsung-Mobile', '25000', '10', '2026-08-02'),
('Mouse-Logitech-Accessories', '800', '25', '2026-08-03'),
('TV-Sony-Electronics', '55000', '4', '2026-08-04'),
('Keyboard-HP-Accessories', '1500', '20', '2026-08-05'),
('Tablet-Apple-Electronics', '45000', '7', '2026-08-06'),
('Headphones-JBL-Audio', '3500', '15', '2026-08-07'),
('Monitor-LG-Electronics', '18000', '8', '2026-08-08'),
('Charger-Belkin-Accessories', '1200', '30', '2026-08-09'),
('Smartwatch-Noise-Wearable', '4000', '12', '2026-08-10'),
('Camera-Canon-Electronics', '65000', '3', '2026-08-11'),
('Printer-HP-Electronics', '15000', '6', '2026-08-12'),
('Speaker-Sony-Audio', '7000', '10', '2026-08-13'),
('Powerbank-Mi-Accessories', '1800', '18', '2026-08-14'),
('Keyboard-Logitech-Accessories', '2200', '14', '2026-08-15'),
('Laptop-HP-Electronics', '62000', '5', '2026-08-16'),
('Phone-Apple-Mobile', '85000', '4', '2026-08-17'),
('Earbuds-Boat-Audio', '2500', '22', '2026-08-18'),
('Tablet-Samsung-Electronics', '32000', '9', '2026-08-19'),
('Mouse-HP-Accessories', '900', '35', '2026-08-20'),
('TV-LG-Electronics', '48000', '6', '2026-08-21'),
('Smartwatch-Samsung-Wearable', '12000', '8', '2026-08-22'),
('Camera-Nikon-Electronics', '72000', '3', '2026-08-23'),
('Speaker-JBL-Audio', '5500', '13', '2026-08-24'),
('Charger-Samsung-Accessories', '1000', '28', '2026-08-25');

SELECT
    ProductID,
    PARSENAME(REPLACE(ProductDetails, '-', '.'), 3) AS ProductName,
    PARSENAME(REPLACE(ProductDetails, '-', '.'), 2) AS Brand,
    PARSENAME(REPLACE(ProductDetails, '-', '.'), 1) AS Category,
    Price,
    Quantity,
    ProductDate
FROM ProductData; 

ALTER TABLE ProductData
ALTER COLUMN Price DECIMAL(10,2);

ALTER TABLE ProductData
ALTER COLUMN Quantity INT;

ALTER TABLE ProductData
ALTER COLUMN ProductDate DATE;

SELECT * FROM ProductData;

SELECT
    ProductID,
    PARSENAME(REPLACE(ProductDetails, '-', '.'), 3) AS ProductName,
    PARSENAME(REPLACE(ProductDetails, '-', '.'), 2) AS Brand,
    PARSENAME(REPLACE(ProductDetails, '-', '.'), 1) AS Category,
    Price,
    Quantity,
    ProductDate,
    CASE
        WHEN Price >= 50000 THEN 'High Price'
        WHEN Price >= 10000 THEN 'Medium Price'
        ELSE 'Low Price'
    END AS PriceCategory
FROM ProductData;

USE project;
GO

SELECT * FROM ProductData;

SELECT COUNT(*) AS TotalRows
FROM ProductData;
 
