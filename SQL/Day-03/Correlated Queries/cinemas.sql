


CREATE TABLE cinemas (cinema_id INT PRIMARY KEY, cinema_name VARCHAR(10), city VARCHAR(12));
CREATE TABLE movies (movie_id INT PRIMARY KEY, title VARCHAR(12), genre VARCHAR(8), rating INT);
CREATE TABLE screenings (
  screening_id INT PRIMARY KEY, cinema_id INT, movie_id INT,
  show_date DATE, tickets_sold INT, ticket_price INT
);

INSERT INTO cinemas VALUES
(1,'Galaxy','Bengaluru'),(2,'Star','Chennai'),(3,'Royal','Hyderabad'),
(4,'Metro','Pune'),(5,'Pearl','Chennai'),(6,'Sunset','Bengaluru');

INSERT INTO movies VALUES
(1,'Sky Fall','Action',8),(2,'Love Story','Romance',7),(3,'Laugh Out','Comedy',6),
(4,'Dark Night','Thriller',9),(5,'Space Quest','SciFi',8),(6,'Home Again','Drama',7),
(7,'Speed Run','Action',5),(8,'Quiet Hills','Drama',9),(9,'Joke Club','Comedy',4);

INSERT INTO screenings VALUES
(1,1,1,'2025-11-01',120,250),(2,1,2,'2025-11-02',80,220),(3,1,4,'2025-11-03',150,300),
(4,1,5,'2025-11-04',100,280),(5,2,1,'2025-11-01',90,200),(6,2,3,'2025-11-02',60,180),
(7,2,4,'2025-11-03',130,260),(8,2,6,'2025-11-05',70,190),(9,3,1,'2025-11-02',110,240),
(10,3,5,'2025-11-03',95,270),(11,3,7,'2025-11-04',40,150),(12,3,4,'2025-11-06',140,290),
(13,4,2,'2025-11-01',75,210),(14,4,3,'2025-11-03',85,200),(15,4,6,'2025-11-04',65,180),
(16,4,1,'2025-11-07',100,230),(17,5,4,'2025-11-02',125,250),(18,5,5,'2025-11-05',105,260),
(19,5,7,'2025-11-06',35,140),(20,5,2,'2025-11-07',60,200),(21,1,3,'2025-11-08',70,210),
(22,2,5,'2025-11-08',115,270),(23,3,6,'2025-11-09',55,200),(24,4,4,'2025-11-09',135,280),
(25,1,1,'2025-11-10',130,260),(26,5,3,'2025-11-10',50,170);

/*
Show the movies that have never been screened. 
Display the title and genre.
*/
SELECT m.title,m.genre
FROM movies m 
WHERE NOT EXISTS(SELECT 1 FROM screenings s WHERE s.movie_id = m.movie_id);

SELECT m.title,m.genre
FROM movies m 
WHERE m.movie_id NOT IN (SELECT s.movie_id FROM screenings s);

/*
Show the screenings where the tickets sold are above the average 
tickets sold at the same cinema. Display the cinema name, the movie 
title and the tickets sold, highest first.
*/
SELECT c.cinema_name,m.title,s.tickets_sold
FROM cinemas c 
JOIN screenings s ON s.cinema_id = c.cinema_id
JOIN movies m ON m.movie_id = s.movie_id
WHERE s.tickets_sold > (SELECT AVG(s1.tickets_sold) 
                        FROM screenings s1 
                        WHERE s1.cinema_id = c.cinema_id)
ORDER BY s.tickets_sold DESC;

/*
Show the cinemas whose total revenue (tickets sold × ticket price) 
is above the average total revenue of all cinemas that have screenings. 
Display the cinema name and its revenue, highest first.
*/
SELECT c.cinema_name,SUM(s.tickets_sold * s.ticket_price) AS Total_Revenue
FROM cinemas c 
JOIN screenings s ON s.cinema_id = c.cinema_id
GROUP BY c.cinema_id,c.cinema_name
HAVING SUM(s.tickets_sold * s.ticket_price) > (SELECT AVG(t.rev) 
                        FROM 
                                (
                                  SELECT SUM(s2.tickets_sold * s2.ticket_price) as rev 
                                  FROM screenings s2
                                  GROUP BY s2.cinema_id
                                )
                        t)
ORDER BY Total_Revenue DESC;

/*
For each genre, show the movie with the highest total tickets sold. 
Display the genre, the title and the total tickets. 
Only movies that have been screened count.
*/
SELECT m.genre, m.title,SUM(s.tickets_sold) as Tickets_Sold
FROM movies m 
JOIN screenings s ON s.movie_id = m.movie_id
GROUP BY s.movie_id,m.title,m.genre
HAVING SUM(s.tickets_sold) >= ALL(SELECT SUM(s1.tickets_sold)
                              FROM screenings s1 
                              JOIN movies m1 ON m1.movie_id = s1.movie_id
                              WHERE m1.genre = m.genre
                              GROUP BY m1.movie_id)
ORDER BY Tickets_Sold DESC;


/*
Show the cinemas that have screened every Action movie. 
Display the cinema name.
*/

SELECT c.cinema_name
FROM cinemas c
JOIN screenings s ON s.cinema_id=c.cinema_id 
JOIN movies m ON m.movie_id=s.movie_id
WHERE m.genre = 'Action'
GROUP BY c.cinema_name,c.cinema_id
HAVING COUNT(DISTINCT m.movie_id) = (SELECT COUNT(*) FROM movies m1 WHERE m1.genre='Action');