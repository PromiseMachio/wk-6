CREATE DATABASE machioRunnersdb;
USE machioRunnersdb;
-- Offices table
CREATE TABLE offices (
  officeCode INT PRIMARY KEY,
  city VARCHAR(50),
  country VARCHAR(50)
);

INSERT INTO offices (officeCode, city, country) VALUES
(1, 'New York', 'USA'),
(2, 'Paris', 'France'),
(3, 'Tokyo', 'Japan');

-- Employees table (≥5 rows)
CREATE TABLE employees (
  employeeNumber INT PRIMARY KEY,
  firstName VARCHAR(50),
  lastName VARCHAR(50),
  email VARCHAR(100),
  officeCode INT,
  FOREIGN KEY (officeCode) REFERENCES offices(officeCode)
);

INSERT INTO employees (employeeNumber, firstName, lastName, email, officeCode) VALUES
(101, 'Alice', 'Smith', 'alicesmith@gmail.com', 1),
(102, 'Bob', 'Jones', 'bobjy324@gmail.com', 2),
(103, 'Carol', 'Taylor', 'tylorcarol@gmail.com', 3),
(104, 'David', 'Brown', 'davidbrown@gmail.com', 1),
(105, 'Eva', 'Wilson', 'evawilly@gmail.com', 2);

-- ProductLines table
CREATE TABLE productlines (
  productLine VARCHAR(50) PRIMARY KEY,
  textDescription VARCHAR(255)
);

INSERT INTO productlines (productLine, textDescription) VALUES
('Classic Cars', 'Vintage vehicles'),
('Motorcycles', 'Two-wheeled rides'),
('Planes', 'Aviation models');

-- Products table (≥10 rows)
CREATE TABLE products (
  productCode VARCHAR(20) PRIMARY KEY,
  productName VARCHAR(100),
  productLine VARCHAR(50),
  productVendor VARCHAR(100),
  FOREIGN KEY (productLine) REFERENCES productlines(productLine)
);

INSERT INTO products (productCode, productName, productLine, productVendor) VALUES
('S10_1678', '1952 Alpine Renault 1300', 'Classic Cars', 'Classic Autos'),
('S10_1949', '1952 Alpine Renault 1300', 'Classic Cars', 'Classic Autos'),
('S12_1099', '1968 Ford Mustang', 'Classic Cars', 'AutoArt Studio'),
('S12_1666', '1969 Harley Davidson Ultimate Chopper', 'Motorcycles', 'MotoArt'),
('S18_2248', '1982 Lamborghini Diablo', 'Classic Cars', 'AutoArt Studio'),
('S18_2325', '1982 Jaguar XK', 'Classic Cars', 'Classic Autos'),
('S24_1785', '2000 Harley-Davidson Eagle Drag Bike', 'Motorcycles', 'MotoArt'),
('S24_3969', '2001 Ferrari Enzo', 'Planes', 'FlyHigh Models'),
('S32_3208', '2003 Harley-Davidson V-Rod', 'Motorcycles', 'MotoArt'),
('S32_4486', '2008 Porsche Cayenne', 'Classic Cars', 'AutoArt Studio');

-- Customers table
CREATE TABLE customers (
  customerNumber INT PRIMARY KEY,
  customerName VARCHAR(100)
);

INSERT INTO customers (customerNumber, customerName) VALUES
(201, 'Customer A'), (202, 'Customer B'), (203, 'Customer C');

-- Orders table (≥15 rows)
CREATE TABLE orders (
  orderNumber INT PRIMARY KEY,
  orderDate DATE,
  shippedDate DATE,
  status VARCHAR(20),
  customerNumber INT,
  FOREIGN KEY (customerNumber) REFERENCES customers(customerNumber)
);

INSERT INTO orders (orderNumber, orderDate, shippedDate, status, customerNumber) VALUES
(1, '2025-01-01', '2025-01-03', 'Shipped', 201),
(2, '2025-01-02', '2025-01-05', 'Shipped', 202),
(3, '2025-01-03', NULL, 'In Process', 203),
(4, '2025-01-04', '2025-01-08', 'Shipped', 201),
(5, '2025-01-05', '2025-01-10', 'Shipped', 202),
(6, '2025-01-06', NULL, 'Cancelled', 203),
(7, '2025-01-07', '2025-01-12', 'Shipped', 201),
(8, '2025-01-08', '2025-01-14', 'Shipped', 202),
(9, '2025-01-09', NULL, 'On Hold', 203),
(10, '2025-01-10', '2025-01-15', 'Shipped', 201),
(11, '2025-01-11', '2025-01-17', 'Shipped', 202),
(12, '2025-01-12', '2025-01-18', 'Shipped', 203),
(13, '2025-01-13', NULL, 'In Process', 201),
(14, '2025-01-14', NULL, 'In Process', 202),
(15, '2025-01-15', NULL, 'Cancelled', 203);
