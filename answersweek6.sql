-- 	Question 1
SELECT e.firstName,
       e.lastName,
       e.email,
       e.officeCode
FROM employees e
INNER JOIN offices o
  ON e.officeCode = o.officeCode;

-- Question 2
SELECT p.productName,
       p.productVendor,
       p.productLine
FROM products p
LEFT JOIN productlines pl
  ON p.productLine = pl.productLine;

-- Question 3
-- Option A: With right join and limit (MySQL-style using LIMIT)
SELECT o.orderDate,
       o.shippedDate,
       o.status,
       o.customerNumber
FROM customers c
RIGHT JOIN orders o
  ON c.customerNumber = o.customerNumber
ORDER BY o.orderNumber
LIMIT 10;

-- Option B: ANSI-standard (for SQL Server / Oracle), using TOP:
SELECT
       o.orderDate,
       o.shippedDate,
       o.status,
       o.customerNumber
FROM customers c
RIGHT JOIN orders o
  ON c.customerNumber = o.customerNumber
ORDER BY o.orderNumber;

-- Option C: For Oracle:
SELECT o.orderDate,
       o.shippedDate,
       o.status,
       o.customerNumber
FROM customers c
RIGHT JOIN orders o
  ON c.customerNumber = o.customerNumber
ORDER BY o.orderNumber
LIMIT 10;  -- returns the first 10 rows

