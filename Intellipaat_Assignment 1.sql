create database Intellipaat;

use Intellipaat;

CREATE TABLE Salesman (
SalesmanId INT primary key,
SalesmanName VARCHAR(255),
Commission DECIMAL(10, 2),
City VARCHAR(255) default 'mumbai',
Age INT
);

INSERT INTO Salesman (SalesmanId,SalesmanName, Commission, City, Age)
VALUES
(101, 'Joe', 50, 'California', 17),
(102, 'Simon', 75, 'Texas', 25),
(103, 'Jessie', 105, 'Florida', 35),
(104, 'Danny', 100, 'Texas', 22),
(105, 'Lia', 65, 'New Jersey', 30);

CREATE TABLE Customer (
SalesmanId INT,
CustomerId INT,
CustomerName VARCHAR(255) not null,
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

select * from Salesman;
select * from Customer;
select * from Orders;
---------------------------------------------------------------------------------------------------
--Question - 1
--Fetch the data where the Customer’s name is ending with ‘N’ also get the purchase
--amount value greater than 500.

SELECT * FROM Customer
WHERE CustomerName LIKE '%N' and PurchaseAmount>500;

-----------------------------------------------------------------------------------------------------
--Question - 2
--Using SET operators, retrieve the first result with unique SalesmanId values from two
tables, and the other result containing SalesmanId with duplicates from two tables

SELECT Salesmanid FROM Salesman
UNION 
SELECT Salesmanid FROM Customer
UNION ALL
SELECT Salesmanid FROM Orders;

-----------------------------------------------------------------------------------------------------
--Question - 3
--Display the below columns which has the matching data.
--Orderdate, Salesman Name, Customer Name, Commission, and City which has the
--range of Purchase Amount between 500 to 1500.

 SELECT O.Orderdate,S.SalesmanName,C.CustomerName,S.Commission,S.City
 FROM Salesman AS S
 INNER JOIN Customer AS C
 ON S.Salesmanid=C.Salesmanid
 INNER JOIN Orders AS O
 ON C.Salesmanid=O.Salesmanid
 WHERE PurchaseAmount BETWEEN 500 AND 1500;

 -----------------------------------------------------------------------------------------------------
 --Question - 4
 --Using right join fetch all the results from Salesman and Orders table.

 SELECT * FROM Salesman AS S
 RIGHT JOIN Orders AS O
 ON S.Salesmanid=O.Salesmanid;

 ------------------------------------------------------------------------------------------------------




