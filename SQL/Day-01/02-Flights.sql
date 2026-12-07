-- ==========================================
-- PART 2: FLIGHTS TABLE & QUERIES (SQL SERVER)
-- ==========================================

-- 1. Table Creation
CREATE TABLE flights (
  flight_id INT PRIMARY KEY, 
  airline VARCHAR(15), 
  source VARCHAR(15),
  destination VARCHAR(15), 
  travel_date DATE, 
  duration_min INT,
  fare DECIMAL(8,2), 
  status VARCHAR(12), 
  remarks VARCHAR(30)
);

-- 2. Data Insertion
INSERT INTO flights VALUES
(1,'IndiGo','Bengaluru','Delhi','2025-11-03',170,6200.00,'On Time',NULL),
(2,'Air India','Bengaluru','Mumbai','2025-11-03',105,4800.00,'Delayed','Weather'),
(3,'Vistara','Delhi','Mumbai','2025-11-04',125,5400.00,'On Time',NULL),
(4,'SpiceJet','Hyderabad','Chennai','2025-11-04',80,2900.00,'Cancelled','Technical fault'),
(5,'Akasa','Mumbai','Bengaluru','2025-11-05',105,4100.00,'On Time',NULL),
(6,'IndiGo','Chennai','Kolkata','2025-11-05',135,5100.00,'On Time',NULL),
(7,'Air India','Delhi','Bengaluru','2025-11-06',175,6800.00,'Delayed','Air traffic'),
(8,'Vistara','Pune','Delhi','2025-11-06',125,5900.00,'On Time',NULL),
(9,'SpiceJet','Bengaluru','Hyderabad','2025-11-07',75,2500.00,'On Time',NULL),
(10,'IndiGo','Hyderabad','Mumbai','2025-11-07',90,3700.00,'Delayed','Weather'),
(11,'Akasa','Delhi','Pune','2025-11-08',120,4600.00,'On Time',NULL),
(12,'Air India','Kolkata','Delhi','2025-11-08',140,5700.00,'On Time',NULL),
(13,'Vistara','Mumbai','Chennai','2025-11-09',110,4300.00,'Cancelled','Crew shortage'),
(14,'IndiGo','Bengaluru','Pune','2025-11-09',90,3300.00,'On Time',NULL),
(15,'SpiceJet','Delhi','Kolkata','2025-11-10',135,4900.00,'Delayed','Air traffic'),
(16,'Akasa','Chennai','Bengaluru','2025-11-10',65,2200.00,'On Time',NULL),
(17,'Air India','Mumbai','Delhi','2025-11-11',125,5600.00,'On Time',NULL),
(18,'IndiGo','Pune','Hyderabad','2025-11-11',70,2800.00,'On Time',NULL),
(19,'Vistara','Bengaluru','Kolkata','2025-11-12',150,6100.00,'On Time',NULL),
(20,'SpiceJet','Chennai','Delhi','2025-11-12',170,5800.00,'Cancelled','Technical fault'),
(21,'Akasa','Hyderabad','Delhi','2025-11-13',150,5300.00,'On Time',NULL),
(22,'Air India','Pune','Bengaluru','2025-11-13',85,3100.00,'Delayed','Late aircraft'),
(23,'IndiGo','Delhi','Hyderabad','2025-11-14',145,5000.00,'On Time',NULL),
(24,'Vistara','Kolkata','Mumbai','2025-11-14',165,6400.00,'On Time',NULL),
(25,'Akasa','Bengaluru','Chennai','2025-11-15',60,1900.00,'On Time',NULL),
(26,'SpiceJet','Mumbai','Pune','2025-11-15',50,2100.00,'On Time',NULL);

-- ==========================================
-- QUESTIONS & QUERIES
-- ==========================================

-- Q1: Retrieve the flight ID, destination, and fare for flights heading to cities 
--     starting with 'M' or 'P' (Mumbai or Pune) that cost less than 4,000.
SELECT flight_id, destination, fare 
FROM flights
WHERE (destination LIKE 'M%' OR destination LIKE 'P%')
  AND fare < 4000;

-- Q2: Find the flight ID, airline, status, and remarks for all non-cancelled flights 
--     that have remarks recorded.
SELECT flight_id, airline, status, remarks
FROM flights
WHERE remarks IS NOT NULL 
  AND status <> 'Cancelled';

-- Q3: List the flight ID, source, destination, and fare for flights departing from 
--     Mumbai or Delhi between November 6, 2025, and November 10, 2025 (inclusive), 
--     with a fare greater than 4,500.
SELECT flight_id, source, destination, fare
FROM flights
WHERE travel_date BETWEEN '2025-11-06' AND '2025-11-10'
  AND source IN ('Mumbai', 'Delhi') 
  AND fare > 4500;

-- Q4: Identify all unique airlines that operate flights lasting longer than 150 minutes.
SELECT DISTINCT airline 
FROM flights
WHERE duration_min > 150;

-- Q5: Show the airline, source, destination, and fare of the top 3 most expensive 
--     flights that were not delayed.
SELECT TOP 3 airline, source, destination, fare
FROM flights
WHERE status <> 'Delayed'
ORDER BY fare DESC;