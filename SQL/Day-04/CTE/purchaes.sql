CREATE TABLE shoppers (shopper_id INT PRIMARY KEY, shopper_name VARCHAR(10), city VARCHAR(12));
CREATE TABLE purchases (
  purchase_id INT PRIMARY KEY, shopper_id INT, purchase_date DATE,
  amount INT, status VARCHAR(10)
);

INSERT INTO shoppers VALUES
(1,'Anaya','Bengaluru'),(2,'Bharat','Bengaluru'),(3,'Charu','Chennai'),(4,'Dhruv','Chennai'),
(5,'Esha','Hyderabad'),(6,'Farhan','Hyderabad'),(7,'Gauri','Pune'),(8,'Harsh','Pune'),
(9,'Ishita','Bengaluru'),(10,'Jai','Chennai');

INSERT INTO purchases VALUES
(1,1,'2025-10-05',500,'Delivered'),(2,1,'2025-10-20',700,'Delivered'),(3,1,'2025-11-08',300,'Refunded'),
(4,1,'2025-12-02',650,'Delivered'),(5,2,'2025-10-11',900,'Delivered'),(6,2,'2025-11-14',400,'Delivered'),
(7,2,'2025-12-09',550,'Delivered'),(8,3,'2025-10-03',1200,'Delivered'),(9,3,'2025-10-28',800,'Delivered'),
(10,3,'2025-11-17',600,'Delivered'),(11,3,'2025-11-30',350,'Refunded'),(12,3,'2025-12-12',750,'Delivered'),
(13,4,'2025-10-14',250,'Delivered'),(14,4,'2025-12-15',480,'Delivered'),(15,5,'2025-10-09',1500,'Delivered'),
(16,5,'2025-11-05',650,'Delivered'),(17,5,'2025-12-18',400,'Delivered'),(18,6,'2025-10-22',450,'Refunded'),
(19,6,'2025-11-12',950,'Delivered'),(20,6,'2025-12-04',300,'Delivered'),(21,7,'2025-10-17',1100,'Delivered'),
(22,7,'2025-11-03',500,'Delivered'),(23,7,'2025-11-25',700,'Delivered'),(24,7,'2025-12-20',200,'Refunded'),
(25,8,'2025-11-19',850,'Delivered'),(26,9,'2025-12-06',320,'Refunded'),(27,2,'2025-11-21',550,'Delivered'),
(28,5,'2025-12-22',300,'Delivered'),(29,9,'2025-10-26',600,'Delivered'),(30,8,'2025-12-10',420,'Delivered');

/*
Using Delivered purchases only, show the cities whose total spend is above the average of 
all city totals. Display the city and its total, highest first.
*/
with city_totals as(
  SELECT s.city,SUM(p.amount) as total_amount
  FROM shoppers s
  JOIN  purchases p ON p.shopper_id=s.shopper_id
  WHERE p.status='Delivered'
  GROUP BY s.city
)

SELECT ct.city,ct.total_amount
FROM city_totals ct  
WHERE ct.total_amount > (SELECT AVG(x.total_amount * 1.0) FROM city_totals x)
ORDER BY ct.city,ct.total_amount DESC;
/*
Using Delivered purchases only, put each shopper who has such purchases in a band 
by their total spend: Gold for 3000 or more, Silver for 2000 or more, otherwise Bronze. 
Show each band with the number of shoppers and their combined spend, highest spend first.
*/
 with band_wise as(
  SELECT s.shopper_id,s.shopper_name,SUM(p.amount) as Total_Amount
  FROM shoppers s
  JOIN purchases p ON p.shopper_id=s.shopper_id
  WHERE p.status='Delivered'
  GROUP BY s.shopper_id, s.shopper_name
 ),
banded as(
  SELECT shopper_name,Total_Amount, CASE WHEN Total_Amount >= 3000 THEN 'Golde'
                           WHEN Total_Amount >= 2000 THEN 'Silver'
                           ELSE 'Bronze' END as Band
  FROM band_wise
 )
 SELECT Band,COUNT(*) as Num_Shoppers,SUM(Total_Amount) as Spent
 FROM banded
 GROUP BY Band
 ORDER BY Spent DESC;

/*
Using Delivered purchases only, show the shoppers whose total is above the average 
shopper total of their own city. Display the name, the city, the shopper's total and 
the city's average with 2 decimals. Order by city, then total highest first.
*/
with person_total AS(
  SELECT s.shopper_id,s.shopper_name,s.city,SUM(p.amount) as Total_Amount
  FROM shoppers s 
  JOIN purchases p ON p.shopper_id=s.shopper_id
  WHERE p.status='Delivered'
  GROUP BY s.shopper_id,s.shopper_name,s.city
),
city_avg AS(
  SELECT pt.city,AVG(pt.Total_Amount * 1.0) as Avg 
  FROM person_total pt
  GROUP BY pt.city
)
SELECT pt1.shopper_name,pt1.city,pt1.Total_Amount,CAST(ca.Avg AS DECIMAL(8,2)) as City_Avg
FROM person_total pt1 
JOIN city_avg ca ON ca.city=pt1.city
WHERE pt1.Total_Amount > CAST(ca.Avg AS DECIMAL(8,2))
ORDER BY city,Total_Amount DESC;





/*
Using Delivered purchases only, show the top 2 shoppers in each city by total. 
Display the city, the name, the total and the place (1 or 2), ordered by city and place. 
Cities with only one shopper who has such purchases show just that one.
*/
with top_2 as(
  SELECT s.shopper_id,s.shopper_name,s.city,SUM(p.amount) as Total_Amount
  FROM shoppers s 
  JOIN purchases p ON p.shopper_id=s.shopper_id
  WHERE p.status='Delivered'
  GROUP BY s.shopper_id,s.shopper_name,s.city
),
sample1 AS(
  SELECT city,shopper_name,Total_Amount,ROW_NUMBER() OVER(PARTITION BY city ORDER BY Total_Amount DESC) as rank
  FROM top_2
)
SELECT city,shopper_name,Total_Amount,rank
FROM sample1
WHERE rank <=2
ORDER BY city,rank;
/*
Using Delivered purchases only, show each month's total revenue, the change from the 
previous month (NULL for the first month) and the running total up to that month. Order by month.
*/
with month_wise_reven AS(
  SELECT MONTH(purchase_date) as Mnth,SUM(amount) as Sum_Mnth_Wise
  FROM purchases
  WHERE status='Delivered'
  GROUP BY Month(purchase_date)
),
previuos_mnth AS(
  SELECT Mnth,Sum_Mnth_Wise,LAG(Sum_Mnth_Wise) OVER(ORDER BY Mnth) as Prev_Sale
  FROM month_wise_reven
)
SELECT Mnth,Sum_Mnth_Wise,Sum_Mnth_Wise - Prev_Sale as Change_Prev,
                           SUM(Sum_Mnth_Wise) OVER(ORDER BY Mnth ROWS BETWEEN UNBOUNDED PRECEDING AND CURRENT ROW) as Running_Total
FROM previuos_mnth
ORDER BY Mnth;
 /*
For shoppers with at least 3 purchases of any status, show the name, the number of purchases, 
the number of Refunded ones and the refund percentage with 2 decimals, 
keeping only those whose percentage is above the overall refund percentage 
across all purchases. Highest percentage first.
*/
WITH CT AS (
    SELECT s.shopper_id, s.shopper_name,
           COUNT(*) AS Num_of_Purch,
           COUNT(CASE WHEN p.status = 'Refunded' THEN 1 END) AS Refunded_Ct
    FROM shoppers s
    JOIN purchases p ON p.shopper_id = s.shopper_id
    GROUP BY s.shopper_id, s.shopper_name
    HAVING COUNT(*) >= 3
),
Add_Per AS (
    SELECT shopper_name, Num_of_Purch, Refunded_Ct,
           Refunded_Ct * 100.0 / Num_of_Purch AS Refund_Per
    FROM CT
),
overall AS (
    SELECT COUNT(CASE WHEN status = 'Refunded' THEN 1 END) * 100.0 / COUNT(*) AS overall_pct
    FROM purchases
)
SELECT a.shopper_name, a.Num_of_Purch, a.Refunded_Ct,
       CAST(a.Refund_Per AS DECIMAL(5,2)) AS refund_pct
FROM Add_Per a
CROSS JOIN overall o
WHERE a.Refund_Per > o.overall_pct
ORDER BY a.Refund_Per DESC;