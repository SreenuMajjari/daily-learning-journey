CREATE TABLE schools (school_id INT PRIMARY KEY, school_name VARCHAR(15), city VARCHAR(15));
CREATE TABLE students (student_id INT PRIMARY KEY, student_name VARCHAR(10), school_id INT, grade INT);
CREATE TABLE exam_scores (score_id INT PRIMARY KEY, student_id INT, subject VARCHAR(10), marks INT, exam_date DATE);

INSERT INTO schools VALUES
(1,'Greenfield','Bengaluru'),(2,'Sunrise','Chennai'),(3,'Lakeview','Hyderabad'),
(4,'Hilltop','Pune'),(5,'Riverside','Chennai');

INSERT INTO students VALUES
(1,'Aarav',1,10),(2,'Bhavna',1,10),(3,'Chetan',1,9),(4,'Diya',2,10),(5,'Eshan',2,9),
(6,'Farah',2,10),(7,'Gautam',3,9),(8,'Hema',3,10),(9,'Irfan',3,10),(10,'Jiya',4,9),
(11,'Kabir',4,10),(12,'Lata',5,10),(13,'Mohan',5,9),(14,'Nisha',5,10),(15,'Omkar',4,9);

INSERT INTO exam_scores VALUES
(1,1,'Maths',92,'2025-09-01'),(2,1,'Science',88,'2025-09-02'),(3,1,'English',75,'2025-09-03'),
(4,2,'Maths',81,'2025-09-01'),(5,2,'Science',79,'2025-09-02'),(6,2,'English',90,'2025-09-03'),
(7,3,'Maths',56,'2025-09-01'),(8,3,'Science',64,'2025-09-02'),(9,4,'Maths',70,'2025-09-01'),
(10,4,'Science',85,'2025-09-02'),(11,4,'English',68,'2025-09-03'),(12,5,'Maths',45,'2025-09-01'),
(13,5,'English',58,'2025-09-03'),(14,6,'Maths',95,'2025-09-01'),(15,6,'Science',91,'2025-09-02'),
(16,7,'Maths',60,'2025-09-01'),(17,7,'Science',72,'2025-09-02'),(18,8,'Maths',78,'2025-09-01'),
(19,8,'English',83,'2025-09-03'),(20,9,'Science',55,'2025-09-02'),(21,9,'English',62,'2025-09-03'),
(22,10,'Maths',67,'2025-09-01'),(23,11,'Science',74,'2025-09-02'),(24,11,'English',80,'2025-09-03'),
(25,12,'Maths',89,'2025-09-01'),(26,13,'English',50,'2025-09-03'),(27,14,'Maths',93,'2025-09-01'),
(28,14,'Science',86,'2025-09-02');

/*
Show the exam scores above the average of all marks. 
Display the student name, subject and marks, highest first.
*/
SELECT s.student_name,e.marks,e.subject
FROM students s 
JOIN exam_scores e ON e.student_id=s.student_id
WHERE e.marks > (SELECT AVG(ex.marks) FROM exam_scores ex)
ORDER BY e.marks DESC;

/*
Show the student who scored the lowest marks in Maths.
Display the student name, school name and marks.
*/
SELECT s.student_name,sc.school_name,e.marks 
FROM students s 
JOIN schools sc ON sc.school_id=s.school_id
JOIN exam_scores e ON e.student_id=s.student_id
WHERE e.subject='Maths' AND 
e.marks = (SELECT MIN(ex.marks) FROM exam_scores ex WHERE ex.subject='Maths');

/*
Which schools have an average mark below the average of all marks? 
Show the school name and its average, with exactly 2 decimals, lowest first.
*/

SELECT sc.school_name,CAST(AVG(e.marks * 1.0) as DECIMAL(4,2)) as Avg_Marks_School_Wise
FROM schools sc 
JOIN students s ON s.school_id=sc.school_id
JOIN exam_scores e ON e.student_id=s.student_id
GROUP BY sc.school_name
HAVING CAST(AVG(e.marks * 1.0) as DECIMAL(4,2)) < (SELECT AVG(ex.marks * 1.0) FROM exam_scores ex)
ORDER BY Avg_Marks_School_Wise ASC;



/*
For the English exam only, show the students who scored above the English average. 
Display the student name, their marks, and how far above the English average they are.
*/
SELECT s.student_name, e.marks, e.marks - (SELECT AVG(ex.marks * 1.0) FROM exam_scores ex WHERE ex.subject='English')
FROM students s
JOIN exam_scores e ON e.student_id=s.student_id
WHERE e.subject='English' AND e.marks > 
(SELECT AVG(ex.marks * 1.0) FROM exam_scores ex WHERE ex.subject='English')
ORDER BY e.marks DESC;

/*
Show the top 3 students by average marks, counting only students whose average is 
above the average marks of all students from Chennai schools. 
Display the student name and their average with exactly 2 decimals.
*/
SELECT TOP 3 s.student_name,CAST(AVG(e.marks * 1.0) AS DECIMAL(4,2)) as Avg_Marks_School_Chennail
FROM students s 
JOIN exam_scores e ON e.student_id=s.student_id
GROUP BY s.student_id,s.student_name
HAVING CAST(AVG(e.marks * 1.0) AS DECIMAL(4,2)) > 
        (SELECT AVG(ex.marks*1.0) FROM exam_scores ex 
        JOIN students s1 ON s1.student_id=ex.student_id
        JOIN schools sc1 ON sc1.school_id=s1.school_id
        WHERE sc1.city='Chennai')
        ORDER BY Avg_Marks_School_Chennail DESC;