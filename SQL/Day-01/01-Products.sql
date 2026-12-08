-- ==========================================
-- PART 1: PRODUCTS TABLE & QUERIES (SQL SERVER)
-- ==========================================

-- 1. Table Creation
-- CREATE TABLE products (
--   product_id INT PRIMARY KEY, 
--   product_name VARCHAR(40), 
--   category VARCHAR(20),
--   brand VARCHAR(20), 
--   price DECIMAL(8,2), 
--   stock INT, 
--   added_on DATE
-- );

-- 2. Data Insertion
INSERT INTO products VALUES
(1,'Wireless Mouse','Electronics','Logitech',799.00,120,'2025-01-15'),
(2,'Mechanical Keyboard','Electronics','Keychron',4999.00,35,'2025-02-02'),
(3,'USB-C Cable','Electronics','Anker',299.00,300,'2025-02-10'),
(4,'Bluetooth Speaker','Electronics','JBL',2999.00,60,'2025-03-05'),
(5,'Noise Cancelling Headphones','Electronics','Sony',8999.00,18,'2025-03-18'),
(6,'Running Shoes','Footwear','Nike',5499.00,45,'2025-04-01'),
(7,'Sports Sandals','Footwear','Puma',1799.00,80,'2025-04-12'),
(8,'Formal Shoes','Footwear','Bata',2499.00,0,'2025-04-20'),
(9,'Cotton T-Shirt','Clothing','Levis',899.00,200,'2025-05-03'),
(10,'Denim Jeans','Clothing','Levis',2799.00,90,'2025-05-09'),
(11,'Hooded Sweatshirt','Clothing','Nike',3299.00,25,'2025-05-22'),
(12,'Formal Shirt','Clothing','Arrow',1999.00,70,'2025-06-01'),
(13,'Steel Water Bottle','Kitchen','Milton',649.00,150,'2025-06-10'),
(14,'Non-stick Pan','Kitchen','Prestige',1599.00,0,'2025-06-18'),
(15,'Mixer Grinder','Kitchen','Bajaj',3999.00,22,'2025-07-04'),
(16,'Lunch Box','Kitchen','Milton',499.00,110,'2025-07-15'),
(17,'Yoga Mat','Fitness','Decathlon',999.00,85,'2025-07-28'),
(18,'Dumbbell Set','Fitness','Decathlon',3499.00,15,'2025-08-06'),
(19,'Resistance Bands','Fitness','Boldfit',549.00,140,'2025-08-14'),
(20,'Protein Shaker','Fitness','Boldfit',349.00,0,'2025-08-25'),
(21,'Backpack','Accessories','Wildcraft',1999.00,55,'2025-09-02'),
(22,'Sunglasses','Accessories','Fastrack',1299.00,40,'2025-09-11'),
(23,'Leather Wallet','Accessories','Hidesign',1499.00,65,'2025-09-19'),
(24,'Wrist Watch','Accessories','Titan',4599.00,12,'2025-09-27'),
(25,'Laptop Stand','Electronics','Portronics',1199.00,48,'2025-10-05'),
(26,'Webcam','Electronics','Logitech',3499.00,0,'2025-10-14');

-- ==========================================
-- QUESTIONS & QUERIES
-- ==========================================

-- Q1: Retrieve the names and prices of all Electronics products priced under 3,000, 
--     sorted from lowest to highest price.
SELECT product_name, price
FROM products
WHERE category = 'Electronics' AND price < 3000
ORDER BY price ASC;

-- Q2: List all unique product brands in alphabetical order.
SELECT DISTINCT brand
FROM products
ORDER BY brand ASC;

-- Q3: Find the names and stock counts of products with low inventory 
--     (fewer than 20 items in stock), sorted from lowest stock to highest.
SELECT product_name, stock
FROM products
WHERE stock < 20
ORDER BY stock ASC;

-- Q4: Find the names of all products that contain "Shoes" or "Shirt" in their name 
--     and are priced between 1,000 and 5,000 (inclusive).
SELECT product_name
FROM products
WHERE (product_name LIKE '%Shoes%' OR product_name LIKE '%Shirt%')
  AND price BETWEEN 1000 AND 5000;

-- Q5: Display the top 3 most expensive in-stock products belonging to the 
--     Clothing, Footwear, or Fitness categories, showing their name, category, and price.
SELECT TOP 3 product_name, category, price
FROM products
WHERE category IN ('Clothing', 'Footwear', 'Fitness') AND stock > 0
ORDER BY price DESC;