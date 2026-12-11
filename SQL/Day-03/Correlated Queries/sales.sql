
CREATE TABLE salespeople (sp_id INT PRIMARY KEY, sp_name VARCHAR(10), region VARCHAR(8));
CREATE TABLE sales (sale_id INT PRIMARY KEY, sp_id INT, sale_date DATE, amount INT);

INSERT INTO salespeople VALUES
(1,'Anand','North'),(2,'Bhumi','North'),(3,'Chandra','South'),(4,'Deepak','South'),
(5,'Esha','East'),(6,'Farid','East'),(7,'Gita','West');

INSERT INTO sales VALUES
(1,1,'2025-10-01',5000),(2,1,'2025-10-08',7500),(3,1,'2025-10-15',3000),(4,1,'2025-10-22',9000),
(5,2,'2025-10-02',4000),(6,2,'2025-10-09',6500),(7,2,'2025-10-16',8000),(8,2,'2025-10-23',2500),
(9,3,'2025-10-03',12000),(10,3,'2025-10-10',4500),(11,3,'2025-10-17',6000),(12,3,'2025-10-24',3500),
(13,4,'2025-10-04',2000),(14,4,'2025-10-11',5500),(15,4,'2025-10-18',7000),(16,5,'2025-10-05',8500),
(17,5,'2025-10-12',1500),(18,5,'2025-10-19',4800),(19,5,'2025-10-26',6200),(20,6,'2025-10-06',3200),
(21,6,'2025-10-13',9500),(22,6,'2025-10-20',5100),(23,4,'2025-10-25',6800),(24,6,'2025-10-27',4200),
(25,1,'2025-10-29',6100),(26,2,'2025-10-30',3000);


/*
Show the sales whose amount is above the average sale amount of the same salesperson. 
Display the salesperson name, the sale date and the amount, highest first.
*/
SELECT sp.sp_name,s.sale_date,s.amount
FROM salespeople sp
JOIN sales s ON s.sp_id=sp.sp_id
WHERE s.amount > (SELECT AVG(s1.amount) FROM sales s1 WHERE s1.sp_id = sp.sp_id)
ORDER BY s.amount DESC;

/*
For each salesperson, show their largest sale. 
Display the name, the sale date and the amount. 
Salespeople with no sales shouldn’t appear.
*/
SELECT sp.sp_name,s.sale_date,s.amount
FROM salespeople sp
JOIN sales s ON s.sp_id=sp.sp_id
WHERE s.amount = (SELECT MAX(s1.amount) FROM sales s1 WHERE s1.sp_id=sp.sp_id)
ORDER BY sp.sp_name;

/*
For every salesperson, including those with no sales, 
show the name, the number of sales and the total amount (0 for both if none). 
Order by total amount, highest first.
*/
SELECT sp.sp_name,COUNT(s.sale_id),COALESCE(SUM(s.amount),0) as Total_Amount
FROM salespeople sp
LEFT JOIN sales s ON s.sp_id=sp.sp_id
GROUP BY sp.sp_name
ORDER BY Total_Amount DESC;

/*
Show each salesperson’s top 2 sales. 
Display the name, the sale date and the amount, 
ordered by name and then amount, highest first.
*/
SELECT sp.sp_name,s.sale_date,s.amount
FROM salespeople sp 
JOIN sales s ON s.sp_id=sp.sp_id
WHERE (SELECT COUNT(*) FROM sales s1 
                  WHERE s1.sp_id = sp.sp_id
                  AND s.amount < s1.amount) < 2
ORDER BY sp.sp_name,s.amount DESC;

/*
Show the salespeople whose most recent sale is above their own 
average sale amount. Display the name,
the date of that most recent sale and its amount.
*/
SELECT sp.sp_name,s.sale_date,s.amount 
FROM salespeople sp 
JOIN sales s ON s.sp_id=sp.sp_id
WHERE s.sale_date =  (SELECT MAX(s1.sale_date) FROM sales s1 
        WHERE s1.sp_id = sp.sp_id)
AND s.amount > (SELECT AVG(s2.amount) FROM sales s2
                WHERE s2.sp_id = sp.sp_id);



/*
For Reference need 
SELECT g.player_id, g.points
FROM games g
WHERE (SELECT COUNT(*)
       FROM games g1
       WHERE g1.player_id = g.player_id
         AND g1.points > g.points) < 2;
*/

