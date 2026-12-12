CREATE TABLE stations (station_id INT PRIMARY KEY, station_name VARCHAR(20), zone VARCHAR(8));
CREATE TABLE rentals (
  rental_id INT PRIMARY KEY, station_id INT, rental_date DATE, minutes INT, fare INT
);

INSERT INTO stations VALUES
(1,'Central Park','North'),(2,'Lake Gate','North'),(3,'Tech Hub','South'),
(4,'Old Town','South'),(5,'Beach Road','East'),(6,'Mall Square','East'),(7,'Hill View','North');

INSERT INTO rentals VALUES
(1,1,'2025-10-03',25,50),(2,1,'2025-10-10',40,80),(3,2,'2025-10-05',15,30),
(4,3,'2025-10-07',50,100),(5,3,'2025-10-14',20,40),(6,4,'2025-10-09',35,70),
(7,5,'2025-10-12',45,90),(8,6,'2025-10-18',10,20),(9,1,'2025-10-22',30,60),
(10,3,'2025-10-25',28,56),(11,1,'2025-11-02',32,64),(12,2,'2025-11-06',18,36),
(13,2,'2025-11-13',42,84),(14,3,'2025-11-08',22,44),(15,4,'2025-11-15',55,110),
(16,4,'2025-11-20',12,24),(17,5,'2025-11-11',38,76),(18,5,'2025-11-19',26,52),
(19,6,'2025-11-23',48,96),(20,1,'2025-11-27',20,40),(21,1,'2025-12-04',36,72),
(22,2,'2025-12-09',14,28),(23,3,'2025-12-12',60,120),(24,3,'2025-12-18',24,48),
(25,4,'2025-12-21',33,66),(26,5,'2025-12-26',29,58),(27,6,'2025-12-28',52,104),
(28,2,'2025-12-30',44,88);


/*
Show each month's number of rentals, total fare, and the change in total fare 
from the previous month. The first month shows NULL.

Make a derived table with one row per month: MONTH(rental_date), the count and the total.
Join it to a second copy of itself on b.m = a.m - 1, using a LEFT JOIN.
Select the change as a.total - b.total.
Check: 3 rows. October is 10 rentals and 596 with NULL, November is 10 and 626 with +30, and December is 8 and 584 with -42.
*/
SELECT a.Month1 AS month_no,
       a.Rentals,
       a.Total_Fare,
       a.Total_Fare - b.Total_F AS Change_Total
FROM (SELECT MONTH(s.rental_date) AS Month1,
             COUNT(*) AS Rentals,
             SUM(s.fare) AS Total_Fare
      FROM rentals s
      GROUP BY MONTH(s.rental_date)) a
LEFT JOIN (SELECT MONTH(s1.rental_date) AS Month2,
                  SUM(s1.fare) AS Total_F
           FROM rentals s1
           GROUP BY MONTH(s1.rental_date)) b ON b.Month2 = a.Month1 - 1
ORDER BY a.Month1;

/*
For each zone, show the number of stations, the total fare and 
the average fare per station with 2 decimals. 
Stations with no rentals count as 0. Highest total first.

Layer 1: one total per station, from stations with a LEFT JOIN to rentals, with COALESCE on the sum.
Layer 2: group layer 1 by zone, with COUNT(*), SUM and AVG(... * 1.0).
Check: 3 rows. North has 3 stations (Hill View has no rentals), a total of 632 and an average of 210.67.
*/

SELECT t.zone,
       COUNT(*) AS stations,
       SUM(t.total) AS total_fare,
       CAST(AVG(t.total * 1.0) AS DECIMAL(8,2)) AS avg_per_station
FROM (SELECT s.station_id, s.zone,
             COALESCE(SUM(r.fare), 0) AS total
      FROM stations s
      LEFT JOIN rentals r ON r.station_id = s.station_id
      GROUP BY s.station_id, s.zone) t
GROUP BY t.zone
ORDER BY total_fare DESC;


/*
Show the stations whose total fare is above the average station total of their own zone. 
Display the station name, the zone, its total and the zone average. 
Stations with no rentals are not part of the average.

Derived table a: one total per station (inner join to rentals), with the zone.
Derived table z: the average of those station totals per zone. It needs the same station totals inside it.
Join a to z on the zone, and keep the rows where the total is above the average.
Check: 3 rows, Beach Road, Central Park and Tech Hub.
*/
SELECT s1.station_name,s1.zone,SUM(r1.fare) as Total_Fare_Station_Wise
FROM stations s1 
JOIN rentals r1 ON r1.station_id=s1.station_id
JOIN  (SELECT t.zone,AVG(t.Total_Fare) as Avg_total_fare 
          FROM (SELECT s.station_name,s.zone,SUM(r.fare) as Total_Fare
                  FROM stations s 
                  JOIN rentals r ON r.station_id=s.station_id
                  GROUP BY s.station_name,s.zone
                ) t 
          GROUP BY t.zone
      ) a ON a.zone=s1.zone
GROUP BY s1.station_id,s1.station_name,s1.zone,a. Avg_total_fare 
HAVING SUM(r1.fare) > a.Avg_total_fare;



/*
Show the stations whose total fare in November was higher than in October.
Display the station name, the October fare and the November fare. 
A station needs rentals in both months.

Derived table o: October totals per station, with the month filter in WHERE.
Derived table n: November totals per station.
Join o and n on the station, join stations for the name, and compare.
Check: 4 rows, Beach Road, Lake Gate, Mall Square and Old Town.
*/
SELECT s2.station_name,a.Sum_Oct_Fare,b.Sum_Nov_Fare
FROM stations s2 
JOIN (SELECT s.station_id,SUM(r.fare) as Sum_Oct_Fare
      FROM stations s 
      JOIN rentals r ON r.station_id=s.station_id
      WHERE MONTH(r.rental_date)=10
      GROUP BY s.station_id
    ) a ON s2.station_id=a.station_id
JOIN (SELECT s1.station_id,SUM(r1.fare) as Sum_Nov_Fare
      FROM stations s1 
      JOIN rentals r1 ON r1.station_id=s1.station_id
      WHERE MONTH(r1.rental_date)=11
      GROUP BY s1.station_id
    ) b ON b.station_id=s2.station_id
WHERE Sum_Nov_Fare > Sum_Oct_Fare;







/*
Put every station in a band by its number of rentals: 
5 or more is Busy, 3 or 4 is Normal, otherwise Quiet. 
Show each band with its number of stations and total fare, 
highest total first. Stations with no rentals are Quiet.

Layer 1: one row per station with its rental count and total, using LEFT JOIN and COUNT(r.rental_id).
Layer 2: add the band with CASE on the count.
Layer 3: group by the band, with COUNT(*) and SUM.
Check: 3 rows. Busy has 3 stations and 1040, Normal has 3 and 766, and Quiet has 1 and 0.

Reminders:
Run each layer alone before you wrap it.
Alias every derived table, and name every column inside it.
Use * 1.0 for averages and 100.0 for percentages.
Don't use ORDER BY inside a derived table unless it has TOP.
Check every condition in the question, like the month or the "no rentals" rule, against your query.
*/

-- CREATE TABLE stations (station_id INT PRIMARY KEY, station_name VARCHAR(20), zone VARCHAR(8));
-- CREATE TABLE rentals (
--   rental_id INT PRIMARY KEY, station_id INT, rental_date DATE, minutes INT, fare INT
-- );

SELECT t.band,COUNT(*) as band_wise_count,SUM(t.Station_Wise_fare) as Total 
FROM (SELECT (CASE WHEN a.Total_Rental_Per_Station >= 5 THEN 'Busy'
                  WHEN a.Total_Rental_Per_Station >= 3 THEN 'Normal'
                  ELSE 'Quiet' END)band,a.Station_Wise_fare,a.station_id,a.station_name
                  FROM   (SELECT s.station_name,s.station_id,COUNT(rental_id) as Total_Rental_Per_Station,
                            COALESCE(SUM(r.fare),0) as Station_Wise_fare
                            FROM stations s
                            LEFT JOIN rentals r ON r.station_id=s.station_id
                            GROUP BY s.station_name,s.station_id
                          )a
      )t
GROUP BY t.band
HAVING SUM(t.Station_Wise_fare) != 0
ORDER BY Total DESC;





