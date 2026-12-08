-- This is Day-2 Set-2 Hard Questions
CREATE TABLE bank_txns (
  txn_id INT PRIMARY KEY, account_id INT, branch VARCHAR(15),
  txn_type VARCHAR(12), amount INT, txn_date DATE, status VARCHAR(10)
);

INSERT INTO bank_txns VALUES
(1,101,'Bengaluru','Deposit',15000,'2025-08-02','Success'),
(2,101,'Bengaluru','Withdrawal',4000,'2025-08-05','Success'),
(3,102,'Hyderabad','Deposit',22000,'2025-08-06','Success'),
(4,103,'Chennai','Deposit',8000,'2025-08-09','Failed'),
(5,102,'Hyderabad','Withdrawal',12000,'2025-08-12','Success'),
(6,104,'Bengaluru','Deposit',30000,'2025-08-14','Success'),
(7,105,'Chennai','Withdrawal',6000,'2025-08-15','Success'),
(8,103,'Chennai','Deposit',9500,'2025-08-18','Success'),
(9,106,'Hyderabad','Deposit',18000,'2025-08-20','Success'),
(10,101,'Bengaluru','Deposit',7000,'2025-09-01','Success'),
(11,104,'Bengaluru','Withdrawal',15000,'2025-09-03','Failed'),
(12,102,'Hyderabad','Deposit',26000,'2025-09-05','Success'),
(13,107,'Pune','Deposit',11000,'2025-09-07','Success'),
(14,105,'Chennai','Deposit',20000,'2025-09-10','Success'),
(15,106,'Hyderabad','Withdrawal',9000,'2025-09-12','Success'),
(16,107,'Pune','Withdrawal',3000,'2025-09-15','Success'),
(17,103,'Chennai','Withdrawal',5000,'2025-09-18','Success'),
(18,108,'Pune','Deposit',14000,'2025-09-21','Success'),
(19,101,'Bengaluru','Withdrawal',10000,'2025-09-25','Success'),
(20,104,'Bengaluru','Deposit',24000,'2025-10-02','Success'),
(21,105,'Chennai','Withdrawal',8000,'2025-10-04','Failed'),
(22,102,'Hyderabad','Withdrawal',7000,'2025-10-08','Success'),
(23,108,'Pune','Withdrawal',6500,'2025-10-11','Success'),
(24,106,'Hyderabad','Deposit',31000,'2025-10-14','Success'),
(25,107,'Pune','Deposit',17000,'2025-10-17','Success'),
(26,103,'Chennai','Deposit',12000,'2025-10-20','Success'),
(27,108,'Pune','Deposit',9000,'2025-10-23','Success'),
(28,101,'Bengaluru','Deposit',5000,'2025-10-27','Failed');

-- SELECT * FROM bank_txns;

/*
For each branch, show the total of its successful deposits and the total of its successful 
withdrawals as two separate columns, plus the net balance (deposits minus withdrawals). 
Keep only branches with a net balance above 40000, highest first.
*/
SELECT branch,SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE 0 END) AS Success_Deposits,
              SUM(CASE WHEN txn_type='Withdrawal' THEN amount ELSE 0 END) AS Success_Withdraws,
              SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE 0 END) -
              SUM(CASE WHEN txn_type='Withdrawal' THEN amount ELSE 0 END) as Net_Balance 
FROM bank_txns
WHERE status='Success'
GROUP BY branch
HAVING SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE 0 END) -
SUM(CASE WHEN txn_type='Withdrawal' THEN amount ELSE 0 END) >40000
ORDER BY Net_Balance DESC;



/*
Among successful transactions only, find accounts that have at least 3 transactions and 
whose total deposited amount is above 30000. Show the account_id, the number of transactions and 
the total deposited.
*/

SELECT account_id,COUNT(CASE WHEN txn_type='Deposit' OR txn_type='Withdrawal' THEN 1 ELSE 0 END) as Total_Transaction,
SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE 0 END) as Total_Dep_Amount
FROM bank_txns
WHERE status='Success'
GROUP BY account_id
HAVING COUNT(CASE WHEN txn_type='Deposit' OR txn_type='Withdrawal' THEN 1 END) >= 3 AND 
       SUM(CASE WHEN txn_type='Deposit' THEN amount ELSE 0 END) > 30000;




/* For each month number, show the total number of transactions, the number that failed, 
and the failure percentage rounded to 2 decimals. Order by month.
*/
SELECT MONTH(txn_date) as Month,COUNT(CASE WHEN txn_type='Deposit' OR txn_type='Withdrawal' THEN 1 END) as Total_Transaction
,COUNT(CASE WHEN status='Failed' THEN 1 END) as Cases_Failed,
ROUND(COUNT(CASE WHEN status='Failed' THEN 1 END)*100/COUNT(CASE WHEN txn_type='Deposit' OR txn_type='Withdrawal' THEN 1 END),2) as Percentage
FROM bank_txns
GROUP BY MONTH(txn_date)
ORDER BY Month;



/* Find branches whose average successful transaction amount is higher than the average 
successful transaction amount across the whole bank. Show the branch and its average 
rounded to 2 decimals.
*/
SELECT branch,ROUND(AVG(amount),2) as Avg_Amount
FROM bank_txns
WHERE status='Success'
GROUP BY branch
HAVING AVG(amount) > (SELECT AVG(amount) FROM bank_txns WHERE status='Success');



/*
Find accounts where the largest successful withdrawal is at least 40% of the largest 
successful deposit. Show the account_id, the largest withdrawal and the largest deposit. 
Accounts with no successful withdrawal should not appear.
*/
SELECT account_id,MAX(CASE WHEN txn_type='Withdrawal' AND status='Success' THEN amount ELSE 0 END) as With_drwa_Amount,
MAX(CASE WHEN txn_type='Deposit' AND status='Success' THEN amount ELSE 0 END) as Deposit_Amount
FROM bank_txns
WHERE status='Success'
GROUP BY account_id
HAVING MAX(CASE WHEN txn_type='Withdrawal' AND status='Success' THEN amount ELSE 0 END) > (MAX(CASE WHEN txn_type='Deposit' AND status='Success' THEN amount ELSE 0 END)*40)/100; ;