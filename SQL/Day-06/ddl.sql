CREATE TABLE Students(
Student_Id INT PRIMARY KEY,
Name VARCHAR(20) NOT NULL,
Age INT CHECK (Age > 0),
City VARCHAR(20) NOT NULL,
Salary DECIMAL(10,2),
dob DATE
);


INSERT INTO Students VALUES(
  1,'Ravi',22,'Hyderabad',25000,'2025-12-01'
),(2,'Kumar',24,'Chennai',25000,'2025-12-02'),
(3,'Priya',21,'Banglore',28000,'2025-12-03'),
(4,'Sita',23,'Mumbai',35000,'2025-12-11'),
(5,'Arjun',25,'Delhi',40000,'2025-12-07');

-- Adding a new column we should use ADD in SQL or ADD COLUMN IN MYSQL 
-- Modying the Existing Column then use ALTER COLUMN IN SQL or MODIFY IN MYSQL 
-- For Renaming the Table name  


--------------------------------------------

-- Adding New Column
ALTER TABLE Students
ADD Email VARCHAR(30);

/*
ALTER TABLE Students
ADD COLUMN Email VARCHAR(30);
*/

--------------------------------------------

-- Increasing the Column Email size to 100
ALTER TABLE Students
ALTER COLUMN Email VARCHAR(100);

/*
This is MySQL
ALTER TABLE Students
MODIFY Name VARCHAR(100);
*/

--------------------------------------

-- Adding New Column Called Gender 
ALTER TABLE Students
ADD Gender VARCHAR(10);

/* ALTER TABLE Students 
ADD COLUMN Gender VARCHAR(10);
*/

------------------------------------

-- Renaming Table Name 
EXEC sp_rename 'Students','Student';
/*
RENAME TABLE Students TO Student;
*/

------------------------------------

-- Droping Column

ALTER TABLE Student
DROP COLUMN City;
/*
ALTER TABLE Students
DROP COLUMN City;
*/

-------------------------------------

-- DROP TABLE IF EXISTS Student;

-------------------------------------

-- It is For to show databases;
-- SELECT name FROM sys.databases;
/*
SHOW DATABASES; In MYSQL
*/

---------------------------------------

-- Changing the Column Name 
EXEC sp_rename 'Student.Name','Full_Name','COLUMN';

/*
ALTER TABLE Students
RENAME COLUMN Name TO Full_Name;
*/

--------------------------------------------

-- -- Adding Contraint and same for MYSQL 
-- ALTER TABLE Student
-- ADD CONSTRAINT UQ_email UNIQUE(Email);

-------------------------------------------------

-- Adding Check Contraint 
ALTER TABLE Student
ADD CONSTRAINT CHK_Age CHECK (age>18);


---------------------------------------------

-- Adding a Default Contraint
ALTER TABLE Student
ADD CONSTRAINT DF_City
DEFAULT 'Hyderabad' FOR City;
/*
ALTER TABLE Student
ALTER COLUMN City SET DEFAULT 'Hyderabad';
*/


----------------------------------------

-- Adding Not Null Contraint
ALTER TABLE Student
ALTER COLUMN Email VARCHAR(100) NOT NULL;
/*
ALTER TABLE Student 
MODIFY COLUMN Email VARCHAR(100) NOT NULL;
*/

---------------------------------------

-- Adding Not Null On City 
ALTER TABLE Student 
ALTER COLUMN City VARCHAR(20) NOT NULL;

ALTER TABLE Student
MODIFY COLUMN City VARCHAR(20) NOT NULL;

-----------------------------------------

-- Remove Contraint
ALTER TABLE Student
DROP CONSTRAINT UQ_email;

ALTER TABLE Student
DROP INDEX UQ_email;

---------------------------------------------

-- Remove the CHECK

ALTER TABLE Student
DROP CONSTRAINT CHK_Age;

ALTER TABLE Student
DROP INDEX CHK_Age;


-------------------------------------------

-- Remove Default Contraint
ALTER TABLE Student
DROP CONSTRAINT DF_City;


ALTER TABLE Student
ALTER COLUMN City DROP DEFAULT;



