CREATE TABLE drivers (driver_id INT PRIMARY KEY, driver_name VARCHAR(10), city VARCHAR(12));
CREATE TABLE vehicles (vehicle_id INT PRIMARY KEY, plate VARCHAR(12), vehicle_type VARCHAR(8));
CREATE TABLE trips (trip_id INT PRIMARY KEY, driver_id INT NULL, vehicle_id INT, trip_date DATE, distance_km INT, status VARCHAR(10));

INSERT INTO drivers VALUES
(1,'Arjun','Bengaluru'),(2,'Balu','Chennai'),(3,'Charan','Hyderabad'),(4,'Dinesh','Bengaluru'),
(5,'Elan','Chennai'),(6,'Faiz','Pune'),(7,'Gokul','Hyderabad'),(8,'Hari','Pune');

INSERT INTO vehicles VALUES
(1,'KA01AB1234','Sedan'),(2,'KA02CD5678','SUV'),(3,'TN03EF9012','Sedan'),(4,'TS04GH3456','Van'),
(5,'MH05IJ7890','SUV'),(6,'TN06KL1122','Van'),(7,'KA07MN3344','Bike');

INSERT INTO trips VALUES
(1,1,1,'2025-11-01',45,'Completed'),(2,1,2,'2025-11-02',120,'Completed'),
(3,2,3,'2025-11-02',60,'Completed'),(4,2,1,'2025-11-03',30,'Cancelled'),
(5,3,4,'2025-11-03',200,'Completed'),(6,4,2,'2025-11-04',85,'Completed'),
(7,NULL,5,'2025-11-04',50,'Cancelled'),(8,5,3,'2025-11-05',70,'Completed'),
(9,1,3,'2025-11-05',90,'Completed'),(10,3,4,'2025-11-06',150,'Completed'),
(11,6,5,'2025-11-06',110,'Completed'),(12,2,6,'2025-11-07',40,'Completed'),
(13,4,1,'2025-11-07',65,'Cancelled'),(14,NULL,2,'2025-11-08',75,'Cancelled'),
(15,5,6,'2025-11-08',55,'Completed'),(16,3,2,'2025-11-09',130,'Completed'),
(17,1,4,'2025-11-09',160,'Completed'),(18,6,5,'2025-11-10',95,'Completed'),
(19,2,2,'2025-11-10',35,'Completed'),(20,4,3,'2025-11-11',100,'Completed'),
(21,5,1,'2025-11-11',25,'Cancelled'),(22,3,6,'2025-11-12',180,'Completed'),
(23,6,4,'2025-11-12',140,'Cancelled'),(24,1,5,'2025-11-13',105,'Completed'),
(25,2,4,'2025-11-13',125,'Completed'),(26,4,6,'2025-11-14',60,'Completed');


/*
Show the drivers who have never been assigned a trip. Display the name and city.
*/
SELECT d.driver_name,d.city
FROM drivers d 
WHERE d.driver_id NOT IN (SELECT t.driver_id FROM trips t);

/*
Show the vehicles that have never been used on a Completed trip. Display the plate and type.
*/
SELECT v.plate,v.vehicle_type
FROM vehicles v 
WHERE NOT EXISTS (SELECT 1 FROM trips t 
                  WHERE t.vehicle_id = v.vehicle_id
                  AND t.status='Completed');

/*
Show the drivers who have completed at least one trip longer 
than 100 km and who have no Cancelled trip. Display the name.
*/
SELECT d.driver_name
FROM drivers d 
WHERE EXISTS (SELECT 1 FROM trips t 
              WHERE t.driver_id = d.driver_id
              AND t.distance_km >100
              AND t.status='Completed'
              
              )
AND NOT EXISTS(SELECT 1 FROM trips t 
              WHERE t.driver_id=d.driver_id
              AND t.status='Cancelled');


/*
Show the vehicles that were driven by at least one Chennai 
driver and by no Pune driver. Display the plate and type.
*/
SELECT v.plate, v.vehicle_type
FROM vehicles v
WHERE EXISTS (SELECT 1
              FROM trips t
              JOIN drivers d ON d.driver_id = t.driver_id
              WHERE t.vehicle_id = v.vehicle_id
                AND d.city = 'Chennai')
  AND NOT EXISTS (SELECT 1
                  FROM trips t2
                  JOIN drivers d2 ON d2.driver_id = t2.driver_id
                  WHERE t2.vehicle_id = v.vehicle_id
                    AND d2.city = 'Pune');
/*
Show the drivers who have driven every vehicle of type ‘Van’. Display the name.
*/
SELECT d.driver_name
FROM drivers d
WHERE NOT EXISTS (SELECT 1
                  FROM vehicles v
                  WHERE v.vehicle_type = 'Van'
                    AND NOT EXISTS (SELECT 1
                                    FROM trips t
                                    WHERE t.driver_id = d.driver_id
                                      AND t.vehicle_id = v.vehicle_id));