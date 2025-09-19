CREATE DATABASE shopdata;
USE shopdata;
-- Creating 1NF 
CREATE TABLE form1 (
OrderID INT,
CustomerName VARCHAR(100),
ProductName VARCHAR(100)
);

INSERT INTO form1 (OrderID, CustomerName, ProductName)
VALUES
(101,'John Doe', 'Laptop'),
(101,'John Doe', 'Mouse'),
(102,'Jane Smith', 'Tablet'),
(102,'Jane Smith', 'Keyboard'),
(102,'Jane Smith', 'Mouse'),
(103,'Emily Clark', 'Keyboard');

-- Creating another table order AND a order product with quantity
CREATE TABLE Order1 (
OrderID INT PRIMARY KEY,
CustomerName VARCHAR(100)
);

CREATE TABLE OrderProduct (
OrderID INT,
ProductName VARCHAR(100),
Quantity INT,
PRIMARY KEY (OrderID, ProductName),
FOREIGN KEY (OrderID) REFERENCES Order1(OrderID)
);

INSERT INTO Order1( OrderID, CustomersName)
VALUES
(101, 'John Doe'),
(102, 'Jane Smith'),
(103, 'Emily Clark');

INSERT INTO OrderProduct(OrderID, ProductName, Quantity)
VALUES
(101, 'Laptop', 1),
(101, 'Mouse',2),
(102, 'Tablet', 2),
(102, 'Keyboard', 1),
(102, 'Mouse', 3),
(103, 'Keyboard',3);



