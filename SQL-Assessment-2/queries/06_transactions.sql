USE hcl_sql_assessment3;

DROP TABLE IF EXISTS Accounts;
CREATE TABLE Accounts (
    Account_ID VARCHAR(10) PRIMARY KEY,
    Holder_Name VARCHAR(50) NOT NULL,
    Balance DECIMAL(12, 2) NOT NULL CHECK (Balance >= 0)
);

INSERT INTO Accounts (Account_ID, Holder_Name, Balance) VALUES
('A', 'Ravi', 20000.00),
('B', 'Priya', 15000.00);

-- Q35 & Task 5: Transfer 5000 from Account A to Account B with COMMIT
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 5000
WHERE Account_ID = 'A';

UPDATE Accounts
SET Balance = Balance + 5000
WHERE Account_ID = 'B';

COMMIT;

SELECT * FROM Accounts;

-- Q40 & Task 5: Separate ROLLBACK example
START TRANSACTION;

UPDATE Accounts
SET Balance = Balance - 3000
WHERE Account_ID = 'A';

ROLLBACK;

SELECT * FROM Accounts;

-- Q38 & Q39: Isolation level check and configuration
SELECT @@transaction_isolation;
SET SESSION TRANSACTION ISOLATION LEVEL READ COMMITTED;
SET SESSION TRANSACTION ISOLATION LEVEL SERIALIZABLE;
SET SESSION TRANSACTION ISOLATION LEVEL REPEATABLE READ;