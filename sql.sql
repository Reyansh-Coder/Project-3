-- Create the PRODUCTS table if it does not exist
CREATE TABLE IF NOT EXISTS PRODUCTS (
    PRODUCT_ID TEXT,
    PRODUCT_NAME TEXT,
    SUPPLIER_ID TEXT,
    CATEGORY_ID TEXT,
    UNIT TEXT,
    PRICE REAL
);

-- Insert different sample data into the PRODUCTS table
INSERT INTO PRODUCTS (PRODUCT_ID, PRODUCT_NAME, SUPPLIER_ID, CATEGORY_ID, UNIT, PRICE) VALUES
('101', 'LAPTOP', '201', 'A', '1 UNIT', 55000),
('102', 'MOUSE', '202', 'A', '1 UNIT', 500),
('103', 'KEYBOARD', '202', 'A', '1 UNIT', 1200),
('104', 'MONITOR', '203', 'B', '1 UNIT', 15000),
('105', 'PRINTER', '204', 'B', '1 UNIT', 8000),
('106', 'SPEAKERS', '205', 'C', '1 UNIT', 3000);

-- Aggregate Functions

-- 1. Count total products
SELECT COUNT(*) AS Total_Products
FROM PRODUCTS;

-- 2. Find average price
SELECT AVG(PRICE) AS Average_Price
FROM PRODUCTS;

-- 3. Find total price
SELECT SUM(PRICE) AS Total_Price
FROM PRODUCTS;

-- 4. Find lowest priced product
SELECT MIN(PRICE) AS Lowest_Price
FROM PRODUCTS;

-- 5. Find highest priced product
SELECT MAX(PRICE) AS Highest_Price
FROM PRODUCTS;

-- 6. Count products category-wise
SELECT CATEGORY_ID, COUNT(*) AS Product_Count
FROM PRODUCTS
GROUP BY CATEGORY_ID;

-- 7. Total price category-wise
SELECT CATEGORY_ID, SUM(PRICE) AS Category_Total
FROM PRODUCTS
GROUP BY CATEGORY_ID;
