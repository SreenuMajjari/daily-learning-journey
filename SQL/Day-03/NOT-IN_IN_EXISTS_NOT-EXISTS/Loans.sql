CREATE TABLE members (member_id INT PRIMARY KEY, member_name VARCHAR(10), city VARCHAR(12));
CREATE TABLE books (book_id INT PRIMARY KEY, title VARCHAR(20), genre VARCHAR(10), price INT);
CREATE TABLE loans (loan_id INT PRIMARY KEY, member_id INT, book_id INT, loan_date DATE, returned CHAR(1));

INSERT INTO members VALUES
(1,'Arun','Bengaluru'),(2,'Bela','Chennai'),(3,'Chirag','Hyderabad'),(4,'Dhruv','Bengaluru'),
(5,'Esha','Pune'),(6,'Farhan','Chennai'),(7,'Gita','Hyderabad'),(8,'Harsh','Pune'),
(9,'Isha','Bengaluru'),(10,'Jai','Chennai');

INSERT INTO books VALUES
(1,'Atomic Habits','SelfHelp',450),(2,'Deep Work','SelfHelp',500),(3,'Clean Code','Tech',900),
(4,'SQL Cookbook','Tech',1100),(5,'The Alchemist','Fiction',300),(6,'Gone Girl','Fiction',350),
(7,'Sapiens','History',600),(8,'Guns Germs Steel','History',650),(9,'Rich Dad','Finance',400),
(10,'Zero to One','Finance',550);

INSERT INTO loans VALUES
(1,1,1,'2025-09-01','Y'),(2,1,3,'2025-09-05','Y'),(3,1,4,'2025-09-10','N'),
(4,2,2,'2025-09-02','Y'),(5,2,5,'2025-09-08','Y'),(6,2,6,'2025-09-15','N'),
(7,3,3,'2025-09-03','Y'),(8,3,4,'2025-09-12','Y'),(9,3,7,'2025-09-20','N'),
(10,4,1,'2025-09-04','Y'),(11,4,2,'2025-09-09','Y'),(12,4,7,'2025-09-18','Y'),
(13,4,8,'2025-09-25','N'),(14,5,5,'2025-09-06','Y'),(15,5,6,'2025-09-14','Y'),
(16,6,3,'2025-09-07','Y'),(17,6,1,'2025-09-16','N'),(18,7,4,'2025-09-11','Y'),
(19,7,7,'2025-09-22','Y'),(20,7,8,'2025-09-28','Y'),(21,8,2,'2025-10-01','N'),
(22,8,5,'2025-10-03','Y'),(23,1,2,'2025-10-05','Y'),(24,3,1,'2025-10-07','Y'),
(25,6,6,'2025-10-09','Y'),(26,2,7,'2025-10-11','N');

/*
Show the members who have borrowed at least one Tech book. 
Display the member name and city.
*/
SELECT m.member_name,m.city 
FROM members m 
WHERE m.member_id IN (SELECT l1.member_id 
                      FROM loans l1
                      JOIN books b ON b.book_id=l1.book_id
                      WHERE b.genre='Tech');

/*
Show the books that no member has ever borrowed. 
Display the title and genre.
*/
SELECT b.title,b.genre
FROM books b 
WHERE book_id NOT IN (SELECT l1.book_id FROM loans l1);


/*
Show the members who have never borrowed a Fiction book, 
including members with no loans at all. 
Display the member name.
*/
SELECT m.member_name
FROM members m 
WHERE m.member_id NOT IN (SELECT l1.member_id FROM loans l1
                          JOIN books b1 ON b1.book_id=l1.book_id
                          WHERE genre='Fiction' AND returned='Y') 
 


/*
Show the members who currently have an unreturned book (returned = 'N') 
and who have borrowed more than 2 books in total. Display the member name.
*/
SELECT m.member_name 
FROM members m 
WHERE EXISTS (SELECT 1 FROM loans l1
              where l1.member_id=m.member_id AND l1.returned='N')
AND  m.member_id IN (SELECT l1.member_id FROM loans l1
                      GROUP BY l1.member_id
                      HAVING COUNT(*) > 2); 


/*
Show the books that were borrowed by at least one member from Chennai 
and by no member from Pune. Display the title.
*/
SELECT b.title
FROM books b 
WHERE b.book_id IN (SELECT l1.book_id FROM loans l1 
                    JOIN members m ON m.member_id=l1.member_id
                    WHERE m.city = 'Chennai'
                    GROUP BY l1.book_id
                    HAVING COUNT(*) >=1)
AND  NOT EXISTS (SELECT 1 FROM loans l1 
                          JOIN members m1 ON m1.member_id=l1.member_id
                          WHERE l1.book_id = b.book_id AND m1.city='Pune');