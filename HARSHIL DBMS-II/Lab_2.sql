CREATE DATABASE Harshil_104

--- CREATE Table
CREATE TABLE Employee (
    EID INT,
    EName VARCHAR(100),
    Gender VARCHAR(10),
    JoiningDate DATETIME,
    Salary DECIMAL(8,2),
    City VARCHAR(100)
);

--- INSERT Data
INSERT INTO Employee VALUES
(1, 'Nick', 'Male', '2013-01-01', 4000, 'London'),
(2, 'Julian', 'Female', '2014-10-01', 3000, 'New York'),
(3, 'Roy', 'Male', '2016-06-01', 3500, 'London'),
(4, 'Tom', 'Male', NULL, 4500, 'London'),
(5, 'Jerry', 'Male', '2013-02-01', 2800, 'Sydney'),
(6, 'Philip', 'Male', '2015-01-01', 7000, 'New York'),
(7, 'Sara', 'Female', '2017-08-01', 4800, 'Sydney'),
(8, 'Emily', 'Female', '2015-01-01', 5500, 'New York'),
(9, 'Michael', 'Male', NULL, 6500, 'London'),
(10, 'John', 'Male', '2015-01-01', 8800, 'London');

select * from Employee

--1. Update the salary of an employee to 4500 whose EID is 1. 

    UPDATE Employee
    set Salary=4500
    where EID=1
    select * from Employee

--2. Increase the salary of all employees working in the city of London by 7%.

    Update Employee
    set Salary=Salary+(Salary*0.07)
    where City='London'
    select * from Employee

--3. Add a new column Department of type VARCHAR(50) to the Employee table. 

    alter table Employee
    add Department VARCHAR(50)
    select * from Employee

--4. Delete the employee record of the employee whose name is 'Tom'. 

    Delete From Employee
    Where EName='Tom'
    select * from Employee

--5. Modify the Salary column to support 10 digits, including 2 decimal places.

    alter table Employee
    alter column Salary Decimal(10,2)
    select * from Employee

--6. Add new columns, Email VARCHAR(100) and PhoneNumber VARCHAR(15), to store employee 
--emails and phone numbers. 

    Alter table Employee
    add Email VARCHAR(100),PhoneNumber VARCHAR(15)
    select * from Employee    

--7. Rename the Salary column to MonthlySalary. 

    SP_RENAME 'Employee.Salary','MonthlySalary'
    select * from Employee

--8. Remove the PhoneNumber column from the Employee table. 

    Alter Table Employee
    Drop column PhoneNumber
    select * from Employee

--9. Rename the Employee table to EmpMaster. 

    SP_RENAME 'Employee' , 'EmpMaster'
    select * from EmpMaster

--10. Add a CHECK constraint named ck_MonthlySalary to the EmpMaster table to ensure that 
--MonthlySalary is always greater than 0. Test the constraint by attempting to update an employee's 
--salary to -100 and observe the resulting error.

    alter table EmpMaster
    add constraint MonthlySalary CHECK(MonthlySalary>0)
    
    UPDATE EmpMaster
    Set MonthlySalary=-100
    Where Eid=1

--11. Create a backup table named EmpMaster_Backup using the SELECT INTO statement to copy all 
--records from the EmpMaster table. Then, remove all records from the EmpMaster_Backup table 
--using the TRUNCATE command. Finally, verify that the EmpMaster table still contains its original 
--data. 

    Select * into EmpMaster_Backup
    from EmpMaster

    select * from EmpMaster_Backup
    truncate table EmpMaster_Backup

    select * from EmpMaster

--12. Drop the EmpMaster table from the database.

    Drop table EmpMaster
--// lab 2 extra queries
--13. Update the city of the employee named 'Sara' to 'Paris' and increase her salary
--by 500. (Update two columns in one statement.)

    Update Employee
    set EName='Paris' ,salary=500
    Where Ename='Sara'
    select * from Employee

--14. Increase the salary of all female employees who live in New York or Sydney by 10%.
    
    Update Employee
    set Salary=Salary+(Salary*0.1)
    where Gender='Female' and City='New York' or City='Sydney'  

--15. Set the JoiningDate to 01-JAN-2018 for all the employees whose JoiningDate
--is not available (NULL).

    Update Employee
    set JoiningDate='01-JAN-2018'
    where JoiningDate is null

--16. Delete the employees who live in London city and whose name starts with the letter ‘M’.

    Delete From Employee
    Where City='London' and Ename Like 'M%'

--17. Make the EID column NOT NULL and add a PRIMARY KEY constraint named pk_Employee on it. 
--Test the constraint by inserting a duplicate EID, then drop the constraint.

    alTER TABLE Employee
    alter column EID INT NOT NULL

    ALTER TABLE EMPLOYEE
    ADD CONSTRAINT pk_Employee PRIMARY KEY(EID)



