CREATE TABLE employees (emp_id INT PRIMARY KEY, emp_name VARCHAR(10), dept VARCHAR(10), city VARCHAR(12));
CREATE TABLE courses (course_id INT PRIMARY KEY, course_name VARCHAR(20), category VARCHAR(12), hours INT);
CREATE TABLE completions (comp_id INT PRIMARY KEY, emp_id INT, course_id INT, completed_on DATE, score INT);
INSERT INTO employees VALUES
(1,'Anil','IT','Bengaluru'),(2,'Bela','HR','Chennai'),(3,'Chetan','IT','Pune'),
(4,'Disha','Finance','Bengaluru'),(5,'Eshan','IT','Chennai'),(6,'Farah','HR','Pune'),
(7,'Girish','Finance','Hyderabad'),(8,'Hema','IT','Hyderabad'),(9,'Imran','HR','Bengaluru'),
(10,'Jaya','Finance','Chennai');
INSERT INTO courses VALUES
(1,'Java Advanced','Technical',20),(2,'SQL Mastery','Technical',15),(3,'Cloud Basics','Technical',12),
(4,'Leadership 101','SoftSkills',8),(5,'Communication','SoftSkills',6),(6,'Time Management','SoftSkills',4),
(7,'Fire Safety','Compliance',2),(8,'Data Privacy','Compliance',3),(9,'Cyber Awareness','Compliance',3);
INSERT INTO completions VALUES
(1,1,1,'2025-06-01',88),(2,1,2,'2025-06-15',92),(3,1,7,'2025-07-01',75),
(4,2,4,'2025-06-05',70),(5,2,5,'2025-06-20',85),(6,2,7,'2025-07-02',45),
(7,3,1,'2025-06-10',60),(8,3,3,'2025-06-25',78),(9,3,6,'2025-07-05',55),
(10,4,2,'2025-06-12',82),(11,4,7,'2025-07-03',90),(12,4,8,'2025-07-10',48),
(13,5,3,'2025-06-18',66),(14,5,4,'2025-06-30',72),(15,6,5,'2025-06-22',95),
(16,6,6,'2025-07-06',58),(17,6,7,'2025-07-08',40),(18,7,1,'2025-06-14',81),
(19,7,8,'2025-07-12',77),(20,8,2,'2025-06-16',94),(21,8,3,'2025-06-28',89),
(22,8,4,'2025-07-09',83),(23,8,7,'2025-07-14',80),(24,7,3,'2025-07-04',62),
(25,10,8,'2025-07-15',68),(26,1,3,'2025-07-20',79);

/*
Show the employees who have completed at least one Technical course. 
Display the name and department.
*/
SELECT e.emp_name,e.dept
FROM employees e 
WHERE  EXISTS(SELECT 1 FROM completions c 
              JOIN courses co ON co.course_id=c.course_id
                      WHERE e.emp_id=c.emp_id
                      AND co.category='Technical');


/*
Show the courses that no employee has completed. 
Display the course name and category.
*/
SELECT co.course_name,co.category
FROM courses co 
WHERE NOT EXISTS(SELECT 1 FROM completions c WHERE c.course_id=co.course_id);




/*
Show the employees from IT or HR who have never completed a SoftSkills course, 
including employees with no completions at all. Display the name and department.
*/
SELECT e.emp_name,e.dept
FROM employees e 
WHERE e.dept IN ('IT','HR') AND 
      NOT EXISTS (SELECT 1 FROM completions c
      JOIN courses co ON co.course_id=c.course_id
      WHERE c.emp_id = e.emp_id AND co.category='SoftSkills');

/*
Show the employees who completed a 
Technical course with a score above 80. Display the name.
*/
SELECT e.emp_name 
FROM employees e 
WHERE e.emp_id IN (SELECT c.emp_id FROM completions c
                  JOIN courses co ON co.course_id=c.course_id
                  WHERE co.category='Technical' 
                  AND c.score > 80);

/*
Show the employees who completed courses from at least 2 different categories and 
who have no completion with a score below 50. Display the name.
*/
SELECT e.emp_name
FROM employees e 
WHERE e.emp_id IN (SELECT c.emp_id FROM completions c
            JOIN courses co ON co.course_id=c.course_id
            GROUP BY c.emp_id
            HAVING COUNT(DISTINCT co.category)>=2
            )
AND NOT EXISTS(SELECT 1 FROM completions c
              WHERE c.emp_id=e.emp_id AND c.score < 50);