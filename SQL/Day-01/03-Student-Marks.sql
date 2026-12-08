-- Student Marks TABLE
-- CREATE TABLE student_marks (
--   record_id INT PRIMARY KEY, student_name VARCHAR(20), department VARCHAR(10),
--   subject VARCHAR(20), marks INT, semester INT
-- );

INSERT INTO student_marks VALUES
(1,'Anil','CSE','Maths',78,1),(2,'Anil','CSE','Programming',88,1),
(3,'Bhavya','CSE','Maths',65,1),(4,'Bhavya','CSE','Programming',92,1),
(5,'Charan','CSE','Maths',45,1),(6,'Charan','CSE','Programming',58,1),
(7,'Deepa','ECE','Maths',82,1),(8,'Deepa','ECE','Electronics',76,1),
(9,'Eshwar','ECE','Maths',55,1),(10,'Eshwar','ECE','Electronics',63,1),
(11,'Fatima','ECE','Maths',90,1),(12,'Fatima','ECE','Electronics',85,1),
(13,'Gopal','MECH','Maths',40,1),(14,'Gopal','MECH','Thermodynamics',52,1),
(15,'Harini','MECH','Maths',71,1),(16,'Harini','MECH','Thermodynamics',68,1),
(17,'Irfan','MECH','Maths',60,1),(18,'Irfan','MECH','Thermodynamics',74,1),
(19,'Anil','CSE','Maths',81,2),(20,'Anil','CSE','Programming',90,2),
(21,'Bhavya','CSE','Maths',70,2),(22,'Deepa','ECE','Maths',79,2),
(23,'Deepa','ECE','Electronics',84,2),(24,'Gopal','MECH','Maths',48,2),
(25,'Harini','MECH','Thermodynamics',77,2),(26,'Fatima','ECE','Electronics',91,2);


-- SELECT * FROM student_marks;

-- How many mark records does each department have?
SELECT department,COUNT(*) AS Ct_Records
FROM student_marks
GROUP BY department;

-- Show the average marks per subject, rounded to 2 decimals, highest average first.
SELECT subject,ROUND(AVG(marks),2) as Avg
FROM student_marks
GROUP BY subject
ORDER BY AVG(marks) DESC;


-- Which departments have an average mark above 70? Show the department and its average.
SELECT department,AVG(marks) AS Avg
FROM student_marks
GROUP BY department
HAVING AVG(marks) > 70;

-- Find students whose total marks across all their records exceed 250. 
-- Show the name and the total.
SELECT student_name,SUM(marks) as Total_marks
FROM student_marks
GROUP BY student_name
HAVING SUM(marks) > 250;

-- For each department and semester, show the highest and lowest marks. 
-- Order by department, then semester.
SELECT department,semester,MIN(marks) AS Min_Marks,MAX(marks) AS Max_Marks
FROM student_marks
GROUP BY department,semester
ORDER BY department,semester;