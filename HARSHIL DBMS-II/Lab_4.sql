----- LAB 4 : IMPLEMENT SQL VIEWS

-------------- 1. SIMPLE VIEW

CREATE TABLE StudentView (
    Rno INT PRIMARY KEY,
    Name VARCHAR(50) NULL,
    Branch VARCHAR(50) NULL,
    SPI DECIMAL(4,2) NULL,
    Bklog INT NULL
);
 

INSERT INTO StudentView VALUES
(101, 'Raju', 'CE', 8.80, 0),
(102, 'Amit', 'CE', 2.20, 3),
(103, 'Sanjay', 'ME', 1.50, 6),
(104, 'Neha', 'EC', 7.65, 1),
(105, 'Meera', 'EE', 5.52, 2),
(106, 'Mahesh', 'EC', 4.50, 3);

--Perform the following queries on the above-given table: 
--1. Create a view Personal with all columns. 

    CREATE VIEW Personal 
    AS
    Select * from StudentView

    Select * from Personal

--2. Create a view Student_Details having columns Name, Branch & SPI. 

    Create View Student_Details 
    AS
    Select Name,Branch,SPI from StudentView
    
    Select * from Student_Details

--3. Create a view named Academic containing the columns RNo, Name, and Branch for students who 
--have more than 2 backlogs. 
    
    Create View Academic 
    As 
    Select Rno,Name,Branch from StudentView
    where Bklog>2

    Select * from Academic

--4. Create a view Student_Pattern having RNo, Name & Branch columns in which Name consists of four 
--letters. 

    create view Student_Pattern 
    As
    Select Rno,Name,Branch from StudentView
    where Name LIKE '____'

    Select * from Student_Pattern

--5. Insert a new record to Academic view. (107, Meet, ME). Remaining all columns must be null. 

    Insert Into Academic VALUES (107,'Meet','ME')
    
--6. Update the branch of Amit from CE to ME in Student_Details view.

    UPDATE Student_Details
    Set Branch='ME'
    Where Name='Amit'

    select * from Student_Details

--7. Delete a student whose roll number is 106 from Academic view.

    Delete From Academic
    where Rno=106

    select * from Academic

--8. Drop the Student_Details view from the database. 

    DROP VIEW Student_Details

--------------- 2. COMPLEX VIEW

CREATE TABLE Customer (
    CustomerID INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    LastName VARCHAR(50) NOT NULL
);
 

CREATE TABLE Account (
    AccountID INT PRIMARY KEY,
    CustomerID INT NULL FOREIGN KEY REFERENCES Customer(CustomerID),
    Balance DECIMAL(10,2) NOT NULL,
    AccountType VARCHAR(50) NOT NULL,
    CreatedDate DATE NOT NULL
);
 

INSERT INTO Customer VALUES
(1, 'John', 'Doe'),
(2, 'Jane', 'Smith'),
(3, 'Michael', 'Johnson'),
(4, 'Mark', 'Wood'),
(5, 'Moin', 'Khan');
 

INSERT INTO Account VALUES
(101, 1, 5000, 'Current', '2023-01-01'),
(102, 1, 8000, 'Saving', '2023-02-25'),
(103, 2, 10000, 'Saving', '2023-03-30'),
(104, 4, 15000, 'Current', '2020-06-15'),
(105, 3, 7500, 'Saving', '2021-11-27'),
(106, 5, 13450, 'Current', '2019-10-13');
 
-- Perform the following queries on the above-given tables: 
--1. Create view that displays all the customers along with their corresponding account balances. 

    CREATE VIEW C_A1
    AS
    SELECT C.CustomerID,C.FirstName,A.Balance FROM 
    Customer C JOIN Account A
    ON C.CustomerID=A.CustomerID

    SELECT * FROM C_A1

--2. Create view that displays total balance for each customer. 

    CREATE VIEW C_A2
    AS
    SELECT C.CustomerID,C.FirstName,SUM(A.Balance) as total_balance FROM 
    Customer C left JOIN Account A
    ON C.CustomerID=A.CustomerID
    GROUP BY C.CustomerID,C.FirstName

    select * from C_A2

--3. Create view that displays customers who have multiple accounts. 
    
    CREATE VIEW C_A3
    AS
    SELECT C.CustomerID,C.FirstName FROM
    Customer C JOIN Account A
    ON C.CustomerID=A.CustomerID
    GROUP BY C.CustomerID,C.FirstName
    Having COUNT(A.AccountID)>1

    SELECT * FROM C_A3

--4. Create a view that displays customers who have the highest account balance. 

    CREATE VIEW C_A6
    AS
    SELECT C.FirstName,C.LastName,A.Balance FROM
    Customer C JOIN Account A
    ON C.CustomerID=A.CustomerID
    WHERE Balance=(Select max(balance) from Account)
    GROUP BY C.FirstName,C.LastName, A.Balance

    select * from C_A6

--5. Create a view that displays minimum and maximum balance for each customer. 

    CREATE VIEW C_A7
    AS
    SELECT C.CustomerID,C.FirstName,MAX(A.Balance)AS MAXBALANCE,MIN(A.Balance) AS MINBALANCE  FROM
    Customer C JOIN Account A
    ON C.CustomerID=A.CustomerID
    GROUP BY C.CustomerID,C.FirstName

    SELECT * FROM C_A7

--6. Create a view that displays name of the customers whose account balance is between 5000 to 10000 
--and account type is Saving. 

    CREATE VIEW C_A8
    AS
    SELECT C.FirstName,A.AccountType FROM 
    Customer C JOIN Account A
    ON C.CustomerID=A.CustomerID
    WHERE A.Balance BETWEEN 5000 AND 10000
    AND A.AccountType='Saving'

--7. Create a view that displays the full name (FirstName + LastName) of each customer with number of 
--accounts and total balance, only for the customers whose total balance is more than 12000.

    CREATE VIEW C_A9
    AS
    SELECT C.CustomerID,C.FirstName+C.LastName AS FULL_NAME,
    COUNT(*) AS TOTALNO,SUM(A.BALANCE) AS TOTAL_BAL
    FROM
    Customer C JOIN Account A 
    ON C.CustomerID=A.CustomerID
    GROUP BY C.CustomerID,C.FirstName,C.LastName
    HAVING SUM(A.BALANCE)>12000

    SELECT * FROM C_A9