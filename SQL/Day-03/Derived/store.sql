CREATE TABLE stores (store_id INT PRIMARY KEY, store_name VARCHAR(15), city VARCHAR(12));
CREATE TABLE daily_sales (  
  sale_id INT PRIMARY KEY, store_id INT, sale_date DATE, units INT, unit_price INT
);

INSERT INTO stores VALUES
(1,'North Mart','Bengaluru'),(2,'City Basket','Bengaluru'),(3,'Sea Side','Chennai'),
(4,'Green Grocers','Chennai'),(5,'Hill Fresh','Pune'),(6,'Lake Store','Hyderabad'),
(7,'Corner Shop','Hyderabad');

INSERT INTO daily_sales VALUES
(1,1,'2025-11-01',40,50),(2,1,'2025-11-02',55,50),(3,1,'2025-11-03',30,60),
(4,1,'2025-11-04',45,55),(5,2,'2025-11-01',20,80),(6,2,'2025-11-02',35,70),
(7,2,'2025-11-05',25,75),(8,3,'2025-11-01',60,40),(9,3,'2025-11-02',70,45),
(10,3,'2025-11-03',50,50),(11,3,'2025-11-06',65,42),(12,4,'2025-11-02',15,90),
(13,4,'2025-11-04',25,85),(14,4,'2025-11-05',20,88),(15,5,'2025-11-01',30,65),
(16,5,'2025-11-03',40,60),(17,5,'2025-11-07',35,62),(18,5,'2025-11-08',28,66),
(19,6,'2025-11-02',80,35),(20,6,'2025-11-04',75,38),(21,6,'2025-11-06',90,36),
(22,2,'2025-11-08',30,72),(23,4,'2025-11-07',18,92),(24,1,'2025-11-08',50,52),
(25,3,'2025-11-08',55,48),(26,6,'2025-11-09',70,40);

/*
1. Stores above the average store revenue. 
Show the stores whose total revenue is above the average of all stores' totals. 
Display the store name and its total, highest first. 
Stores with no sales are not part of the average.

Run a query that gives one total per store.
Put it in FROM (...) t and take AVG(t.total * 1.0). That's one number.
In the outer query, compute each store's total again with a join to stores, and compare it in HAVING.
*/
SELECT s.store_name,SUM(d.units * d.unit_price) as Sum_of_Avg_All_Sales
FROM stores s 
JOIN daily_sales d ON s.store_id=d.store_id
GROUP BY s.store_id,s.store_name
HAVING SUM(d.units * d.unit_price) > (SELECT AVG(t.total * 1.0) 
                                      FROM  (SELECT SUM(d1.unit_price * d1.units) as total 
                                            FROM daily_sales d1
                                            GROUP BY d1.store_id) as t
                                      )
ORDER BY Sum_of_Avg_All_Sales DESC;
/*
2. Revenue bands. 
Put each store with sales in a band by its total revenue: 
Large if 11000 or more, Medium if 8000 or more, otherwise Small. 
Show each band with the number of stores in it, largest count first.

Make the inner query: one row per store, with a CASE band built on SUM(units * unit_price).
Wrap it as a derived table with an alias.
Group the derived table by the band and count.
*/


SELECT b.band,COUNT(*) as HighToLow 
FROM (SELECT t.store_name,CASE WHEN t.total_revenuve >= 11000 THEN 'Larger' 
                                          WHEN t.total_revenuve >= 8000 THEN 'Medium'
                                          ELSE 'Small' END as band
      FROM (SELECT s.store_name,SUM(d.unit_price * d.units) as total_revenuve
            FROM stores s 
            JOIN daily_sales d ON d.store_id=s.store_id
            GROUP BY s.store_id,s.store_name) t) b
GROUP BY b.band
ORDER BY HighToLow DESC;


/*
3. Best store per city. 
For each city, show the store with the highest total revenue. 
Display the city, the store name and the total.

Make one total per store, together with its city, as a derived table.
Find the maximum total per city (a correlated MAX over the same derived table, or a second derived table joined on the city).
Keep the stores whose total equals their city's maximum.
*/
SELECT s.store_name,s.city,SUM(d.units * d.unit_price) as Revenue 
FROM stores s 
JOIN daily_sales d ON d.store_id=s.store_id
GROUP BY s.store_name,s.store_id,s.city
HAVING SUM(d.units * d.unit_price) = (SELECT MAX(t.total)
                                      FROM 
                                          (SELECT s1.city,SUM(d1.units * d1.unit_price) as total
                                            FROM stores s1
                                            JOIN daily_sales d1  ON d1.store_id=s1.store_id
                                            GROUP BY s1.city,s1.store_id
                                          ) as t
                                      where s.city = t.city
                                     );
                 
/*
4. Share of the grand total. 
Show each store with sales, its total revenue, and 
its share of the total revenue of all stores as a percentage with 2 decimals. 
Order by the share, highest first.

Derived table A: one total per store (with the name).
Derived table B: one row with the grand total.
Join them with CROSS JOIN, and calculate total * 100.0 / grand.
*/



SELECT s1.store_name,SUM(d1.unit_price * d1.units) as total,
                    CAST(SUM(d1.unit_price * d1.units) * 100.0/(SELECT SUM(d2.unit_price * d2.units) as Total_Rev 
                    FROM daily_sales d2) AS DECIMAL(5,2)) as Total_Percentage

FROM stores s1 
JOIN daily_sales d1 ON d1.store_id = s1.store_id
GROUP BY s1.store_id,s1.store_name
ORDER BY total DESC;




/*
5. Stores with more selling days than average. 
Find the average number of selling days per store 
(each row in daily_sales is one selling day for a store), 
then show the stores with more days than that.
 Display the store name and its number of days.

Derived table: one count of days per store.
Average those counts with * 1.0.
Compare each store's count in HAVING.
*/

SELECT s1.store_name,COUNT(*)
FROM stores s1 
JOIN daily_sales d1 ON d1.store_id = s1.store_id
GROUP BY s1.store_id,s1.store_name
HAVING COUNT(*) > 
(SELECT AVG(t.Days1 * 1.0) 
FROM (SELECT s.store_name,COUNT(d.sale_date) as Days1 
      FROM stores s 
      JOIN daily_sales d ON d.store_id=s.store_id
      GROUP BY s.store_id,s.store_name
    ) t);


