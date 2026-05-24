Create Table EmployeeDemographics
(EmployeeID Int,
FirstName Varchar(50),
LastName Varchar(50),
Age Int,
Gender Varchar(50));


CREATE Table EmployeeSalary
(EmployeeID Int,
JobTitle varchar(50),
Salary Int);


INSERT INTO EmployeeDemographics VALUES
(1001, 'Jim' , 'Halpert' , 30, 'Male'),
(1002, 'Pam', 'Beasley', 30, 'Female'),
(1003, 'Dwight', 'Schrute', 29, 'Male'),
(1004, 'Angela', 'Martin', 31, 'Female'),
(1005, 'Toby', 'Flenderson', 32, 'Male'),
(1006, 'Michael', 'Scott', 35, 'Male'),
(1007, 'Meredith', 'Palmer', 32, 'Female'),
(1008, 'Stanley', 'Hudson', 38, 'Male'),
(1009, 'Kevin', 'Malone', 31, 'Male')

INSERT INTO EmployeeSalary VALUES
(1001, 'Salesman', 45000),
(1002, 'Receptionist', 36000),
(1003, 'Salesman', 63000),
(1004, 'Accountant', 47000),
(1005, 'HR', 50000),
(1006, 'Regional Manager', 65000),
(1007, 'Supplier Relations', 41000),
(1008, 'Salesman', 48000),
(1009, 'Accountant', 42000)

SELECT * FROM EmployeeDemographics
WHERE Age <= 32 OR Gender = 'Male'
WHERE FirstName <>  'Jim'

SELECT * FROM EmployeeDemographics
WHERE LastName LIKE '%S%'

SELECT * FROM EmployeeDemographics
WHERE FirstName IN ('Jim', 'Micheal')

SELECT Gender, Age, COUNT(Gender) FROM EmployeeDemographics
GROUP BY Gender, Age

SELECT Gender, COUNT(Gender) AS CountGender FROM EmployeeDemographics
WHERE Age > 31
GROUP BY Gender
ORDER BY CountGender
