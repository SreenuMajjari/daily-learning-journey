-- Data Control Language


-- Granting the Permission
-------------------------------
-- SQL Server
GRANT SELECT 
ON Employee
TO Ravi;

-- MY SQL Server
GRANT SELECT
ON database_name.Employee
TO 'Ravi'@'localhost';
---------------------------------


-- Revoking the permissions
-----------------------------------
-- SQL Server
REVOKE SELECT 
ON Employee
FROM Ravi;

-- My SQL Server
Revoke SELECT
ON database_name.Employee
FROM 'Ravi'@'localhost';
