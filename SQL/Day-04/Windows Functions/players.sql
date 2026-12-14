CREATE TABLE stock_prices (price_id INT PRIMARY KEY, stock VARCHAR(8), trade_date DATE, close_price INT);
CREATE TABLE players (player_id INT PRIMARY KEY, player_name VARCHAR(10), team VARCHAR(8), runs INT);

INSERT INTO stock_prices VALUES
(1,'TCS','2025-12-01',100),(2,'TCS','2025-12-02',102),(3,'TCS','2025-12-03',101),
(4,'TCS','2025-12-04',105),(5,'TCS','2025-12-05',108),(6,'TCS','2025-12-06',107),
(7,'TCS','2025-12-07',110),(8,'TCS','2025-12-08',109),(9,'TCS','2025-12-09',112),
(10,'INFY','2025-12-01',50),(11,'INFY','2025-12-02',49),(12,'INFY','2025-12-03',51),
(13,'INFY','2025-12-04',53),(14,'INFY','2025-12-05',52),(15,'INFY','2025-12-06',55),
(16,'INFY','2025-12-07',54),(17,'INFY','2025-12-08',56),(18,'INFY','2025-12-09',58),
(19,'WIPRO','2025-12-01',30),(20,'WIPRO','2025-12-02',31),(21,'WIPRO','2025-12-03',29),
(22,'WIPRO','2025-12-04',28),(23,'WIPRO','2025-12-05',30),(24,'WIPRO','2025-12-06',32),
(25,'WIPRO','2025-12-07',31),(26,'WIPRO','2025-12-08',33),(27,'WIPRO','2025-12-09',34);

INSERT INTO players VALUES
(1,'Arun','Lions',120),(2,'Bala','Lions',95),(3,'Chetan','Lions',80),(4,'Dev','Lions',80),
(5,'Eshan','Lions',55),(6,'Farid','Lions',30),(7,'Zaid','Lions',10),
(8,'Gopal','Tigers',110),(9,'Hari','Tigers',90),(10,'Imran','Tigers',70),(11,'Jai','Tigers',65),
(12,'Kiran','Tigers',40),(13,'Lokesh','Tigers',25),(14,'Aman','Tigers',5),
(15,'Manoj','Hawks',100),(16,'Nitin','Hawks',85),(17,'Om','Hawks',75),(18,'Pranav','Hawks',60),
(19,'Qadir','Hawks',45),(20,'Ravi','Hawks',20),
(21,'Sagar','Bears',130),(22,'Tarun','Bears',105),(23,'Uday','Bears',50),(24,'Varun','Bears',50),
(25,'Waqar','Bears',35),(26,'Yash','Bears',15);


/*
For every stock and date, show the close price, the next day's close, and 
the change from today to the next day (next day minus today). 
The last day of each stock has no next day and shows NULL. Order by stock and date.

Check: 27 rows. TCS on 1 Dec has next close 102 and change 2. Each stock's last day is NULL.
*/
SELECT t.stock,t.trade_date,t.close_price,t.Next_Date,t.Next_Date - t.close_price as Change 
FROM  (SELECT stock,trade_date,close_price,
          LEAD(close_price) OVER(PARTITION BY stock ORDER BY trade_date) as Next_Date
      FROM stock_prices
    )t
ORDER BY t.stock,t.trade_date;



/*
For every stock and date, show the close price and its 3-day moving average, 
which is the day and the two days before it, rounded to 2 decimals. The first 
two days of a stock average over the days available. Order by stock and date.

Check: 27 rows. TCS gives 100.00, 101.00, 101.00, 102.67. WIPRO gives 30.00, 30.50, 30.00, 29.33.
*/
SELECT stock,trade_date,close_price,AVG(close_price) OVER(PARTITION BY stock ORDER BY trade_date
                                    ROWS BETWEEN 2 PRECEDING AND CURRENT ROW) as Avg_of_Three
FROM stock_prices
ORDER BY stock,trade_date;

/*
For every stock and date, show the close price, the stock's first close and 
the stock's last close in the period. Order by stock and date.

Check: 27 rows. TCS shows 100 and 112, INFY shows 50 and 58, and WIPRO shows 30 and 34 on every row.
*/
SELECT stock,trade_date,close_price,FIRST_VALUE(close_price) OVER(PARTITION BY stock ORDER BY trade_date) as First_close,
                              LAST_VALUE(close_price) OVER(PARTITION BY stock ORDER BY trade_date ROWS BETWEEN CURRENT ROW 
                              AND UNBOUNDED FOLLOWING) as Last_Close
FROM stock_prices
ORDER BY stock,trade_date;

/*
For each player, show the team, name, runs and the player's share of 
their team's total runs with 2 decimals. Order by team, then share highest first, then name.

Check: 26 rows. Lions' total is 470 and Arun's share is 25.53. Bears' Sagar is 33.77.
*/


SELECT team,player_name,runs,CAST(runs * 100.0/SUM(runs) OVER(PARTITION BY team) as DECIMAL(5,2)) as Share_Perc
FROM players 
ORDER BY team,Share_Perc DESC,player_name;

/*
Divide all players into 4 equal groups by runs, highest first, 
with ties broken by name. Show only the players in the top group. 
Display the name, runs and group number, ordered by runs highest first.

Check: 7 rows. Sagar 130, Arun 120, Gopal 110, Tarun 105, Manoj 100, Bala 95 and Hari 90.
*/

SELECT t.player_name,t.runs,t.divide_into_buckets
FROM  (SELECT player_name,runs,NTile(4) OVER(ORDER BY runs DESC,player_name ASC) as divide_into_buckets
      FROM players) t 
WHERE t.divide_into_buckets=1
ORDER BY t.runs DESC;