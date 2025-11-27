 CREATE TABLE Salesman (
 SalesmanId INT,
 Name VARCHAR(255),
 Commission DECIMAL(10, 2),
 City VARCHAR(255),
 Age INT
 )

  INSERT INTO Salesman (SalesmanId, Name, Commission, City, Age)
 VALUES
 (101, 'Joe', 50, 'California', 17),
 (102, 'Simon', 75, 'Texas', 25),
 (103, 'Jessie', 105, 'Florida', 35),
 (104, 'Danny', 100, 'Texas', 22),
 (105, 'Lia', 65, 'New Jersey', 30);

CREATE TABLE Customer (
SalesmanId INT,
CustomerId INT,
CustomerName VARCHAR(255),
PurchaseAmount INT,
);
 

INSERT INTO Customer (SalesmanId, CustomerId, CustomerName, PurchaseAmount)
VALUES
(101, 2345, 'Andrew', 550),
(103, 1575, 'Lucky', 4500),
(104, 2345, 'Andrew', 4000),
(107, 3747, 'Remona', 2700),
(110, 4004, 'Julia', 4545);

CREATE TABLE Orders (OrderId int, CustomerId int, SalesmanId int, Orderdate Date, Amount
money)
 
INSERT INTO Orders Values
(5001,2345,101,'2021-07-01',550),
(5003,1234,105,'2022-02-15',1500)



----TASKS :
--1.Insert a new record in your Orders table.

INSERT INTO Orders VALUES 
(5050, 6789,104, '2025-09-28', 1700);

--2. Add Primary key constraint for SalesmanId column in Salesman table. 
--Add default constraint for City column in Salesman table. 
--Add Foreign key constraint for SalesmanId column in Customer table. 
--Add not null constraint in Customer_name column for the Customer table.

-- i: Make SalesmanId NOT NULL
ALTER TABLE Salesman
ALTER COLUMN SalesmanId INT NOT NULL;

-- ii: Add Primary Key Constraint
ALTER TABLE Salesman
ADD CONSTRAINT PK_Salesman PRIMARY KEY (SalesmanId);


--Add default constraint for City column in Salesman table. 
ALTER TABLE Salesman
ADD CONSTRAINT DF_Salesman_City DEFAULT 'Texas' FOR City;


--Add Foreign key constraint for SalesmanId column in Customer table. 

ALTER TABLE Customer
ADD CONSTRAINT FK_Customer_Salesman FOREIGN KEY (SalesmanId)
REFERENCES Salesman(SalesmanId);


-- Make CustomerId NOT NULL
ALTER TABLE Customer
ALTER COLUMN CustomerId INT NOT NULL;

--add missing SalesmanId
INSERT INTO Salesman (SalesmanId, City)
VALUES (107, 'New York'),
       (110, 'Albuquerque');

--Add Foreign Key
ALTER TABLE Customer
ADD CONSTRAINT FK_Customer_Salesman FOREIGN KEY (SalesmanId)
REFERENCES Salesman(SalesmanId);
;

--Add not null constraint in Customer_name column for the Customer table
Alter table customer
alter column Customername varchar(255) not null;


--3. Fetch the data where the Customer’s name is ending with ‘N’ also get the purchase amount value greater than 500.
SELECT * FROM CUSTOMER 
WHERE CustomerName like '%N'
and PurchaseAmount>500;

--4. Using SET operators, retrieve the first result with
--unique SalesmanId values from two tables ,

SELECT SalesmanId FROM Salesman
UNION
SELECT SalesmanId FROM Customer;

--and the other result containing SalesmanId with duplicates from two tables.
SELECT SalesmanId FROM Salesman
INTERSECT
SELECT SalesmanId FROM Customer;


--5. Display the below columns which has the matching data. Orderdate, Salesman Name, Customer Name, Commission, and City which has the range of Purchase Amount between 500 to 1500

SELECT 
    O.OrderDate,
    S.Name,
    C.CustomerName,
    S.Commission,
    S.City
FROM Orders O
JOIN Customer C ON O.CustomerId = C.CustomerId
JOIN Salesman S ON C.SalesmanId = S.SalesmanId
WHERE O.Amount BETWEEN 500 AND 1500;


--6. Using right join fetch all the results from Salesman and Orders table.

SELECT 
    O.OrderId,
    O.OrderDate,
    O.CustomerId,
    O.Amount,           
    S.SalesmanId,
    S.Name AS SalesmanName,
    S.City,
    S.Commission
FROM Orders O
RIGHT JOIN Salesman S ON O.SalesmanId = S.SalesmanId;

--End