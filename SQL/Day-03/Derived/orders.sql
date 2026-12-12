CREATE TABLE customers (cust_id INT PRIMARY KEY, cust_name VARCHAR(10), city VARCHAR(12));
CREATE TABLE orders (
  order_id INT PRIMARY KEY, cust_id INT, order_date DATE,
  amount INT, status VARCHAR(10)
);

INSERT INTO customers VALUES
(1,'Anaya','Bengaluru'),(2,'Bharat','Bengaluru'),(3,'Charu','Chennai'),
(4,'Dhruv','Chennai'),(5,'Esha','Hyderabad'),(6,'Farhan','Hyderabad'),
(7,'Gauri','Pune'),(8,'Harsh','Pune'),(9,'Ishita','Bengaluru'),(10,'Jai','Chennai');

INSERT INTO orders VALUES
(1,1,'2025-11-01',500,'Delivered'),(2,1,'2025-11-05',700,'Delivered'),
(3,1,'2025-11-12',300,'Cancelled'),(4,2,'2025-11-02',900,'Delivered'),
(5,2,'2025-11-09',400,'Delivered'),(6,3,'2025-11-03',1200,'Delivered'),
(7,3,'2025-11-10',800,'Delivered'),(8,3,'2025-11-17',600,'Delivered'),
(9,3,'2025-11-24',350,'Cancelled'),(10,4,'2025-11-04',250,'Delivered'),
(11,5,'2025-11-06',1500,'Delivered'),(12,5,'2025-11-13',650,'Delivered'),
(13,6,'2025-11-07',450,'Cancelled'),(14,6,'2025-11-14',950,'Delivered'),
(15,6,'2025-11-21',300,'Delivered'),(16,7,'2025-11-08',1100,'Delivered'),
(17,7,'2025-11-15',500,'Delivered'),(18,7,'2025-11-22',700,'Delivered'),
(19,7,'2025-11-29',200,'Cancelled'),(20,8,'2025-11-11',850,'Delivered'),
(21,1,'2025-11-19',650,'Delivered'),(22,2,'2025-11-16',550,'Delivered'),
(23,5,'2025-11-20',400,'Delivered'),(24,9,'2025-11-23',320,'Cancelled'),
(25,4,'2025-11-25',480,'Delivered'),(26,3,'2025-11-27',750,'Delivered');




/*
Show how many customers placed exactly 1 order, 2 orders, 3 orders and so on, 
counting orders of every status. Display the order count and the number of customers, 
ordered by the order count.
*/


SELECT t.ct as Order_Count,COUNT(*) as Number_of_Cust
FROM 
  (SELECT c.cust_name,COUNT(*) as ct
  FROM customers c 
  JOIN orders o ON o.cust_id=c.cust_id
  GROUP BY c.cust_id,c.cust_name
  ) t
GROUP BY t.ct 
ORDER BY Order_Count;


/*
Using Delivered orders only, show each city's number of customers who have
 a Delivered order and its total Delivered revenue. 
 Keep only the cities whose total is above the average of all city totals, highest first.
*/


SELECT c.city,
      COUNT(DISTINCT c.cust_id) AS Number_of_Cust,
      SUM(o.amount) AS Revenue
FROM customers c
JOIN orders o ON o.cust_id = c.cust_id
WHERE o.status = 'Delivered'
GROUP BY c.city
HAVING SUM(o.amount) > (SELECT AVG(t.revenue * 1.0)
      FROM (SELECT SUM(o2.amount) AS revenue
        FROM customers c2
        JOIN orders o2 ON o2.cust_id = c2.cust_id
        WHERE o2.status = 'Delivered'
        GROUP BY c2.city)
      t);

/*
For each customer with a Delivered order, show the name, the city,  
the customer's Delivered total and the customer's share of their city's 
Delivered total, with 2 decimals. Order by city, then by share, highest first.

Derived table a: one Delivered total per customer, with the name and city.
Derived table b: one Delivered total per city.
Join a to b on the city, and calculate total * 100.0 / city_total.
Check: 8 rows, and the shares within each city add up to about 100.
*/


SELECT t.cust_name,t.city,t.total_rev,CAST(total_rev * 100.0/b.total_city AS DECIMAL(4,2)) as Percentage_Share
FROM  (SELECT c.cust_name,c.city,SUM(o.amount) as total_rev
        FROM customers c 
        JOIN orders o ON o.cust_id=c.cust_id
        WHERE o.status='Delivered'
        GROUP BY c.cust_id,c.cust_name,c.city
      ) t
JOIN (SELECT c1.city,SUM(o1.amount) as total_city
      FROM customers c1 
      JOIN orders o1 ON o1.cust_id=c1.cust_id
      WHERE o1.status='Delivered'
      GROUP BY c1.city) b ON t.city = b.city
ORDER BY t.city,Percentage_Share DESC;


/*
Show the customer with the second-highest Delivered total. 
Display the name and the total.

Layer 1: one Delivered total per customer, with the name.
Take the top 2 by total in a derived table (the TOP pattern from the example).
From those two, keep the one with the lower total.
Check: 1 row.
*/
SELECT TOP 1 t.cust_name,t.Total_rev
FROM  (SELECT TOP 2 c.cust_name,SUM(o.amount) as Total_rev
      FROM customers c 
      JOIN orders o ON o.cust_id=c.cust_id
      WHERE o.status='Delivered'
      GROUP BY c.cust_id,c.cust_name
      ORDER BY Total_rev DESC) t
ORDER BY t.Total_rev ASC;




/*
For the customers with at least 3 orders (any status), 
show the name, the total orders, the cancelled orders and 
the cancellation percentage with 2 decimals. Keep only customers whose
percentage is above the overall cancellation percentage of all orders.
Highest percentage first.

Layer 1: one row per customer, with the total orders, the cancelled orders (a conditional count with CASE) and the percentage using 100.0.
Keep the customers with at least 3 orders.
The overall percentage is one number: all cancelled orders over all orders.
Compare layer 1's percentage with that number in the outer query.
Check: 4 rows.
*/

SELECT t.cust_name,t.Total_Orders,t.Canceller_Orders,CAST(t.Canceller_Orders * 100/t.Total_Orders AS DECIMAL(5,2)) as Perct
FROM (SELECT c.cust_name,COUNT(*) as Total_Orders,COUNT(CASE WHEN o.status='Cancelled' THEN 1 END) as Canceller_Orders
      FROM customers c 
      JOIN orders o ON o.cust_id=c.cust_id
      GROUP BY c.cust_id,c.cust_name) t
WHERE t.Total_Orders >=3
AND t.Canceller_Orders * 100/t.Total_Orders > (SELECT COUNT(CASE WHEN o1.status='Cancelled' THEN 1 END)*100.0/COUNT(*) FROM orders o1)
ORDER BY Perct DESC;


