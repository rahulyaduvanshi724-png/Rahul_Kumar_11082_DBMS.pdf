DROP TABLE IF EXISTS Order_Item CASCADE;
DROP TABLE IF EXISTS Orders CASCADE;
DROP TABLE IF EXISTS Product CASCADE;
DROP TABLE IF EXISTS Customer CASCADE;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    city VARCHAR(80)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    category VARCHAR(80),
    price NUMERIC(10,2) CHECK (price >= 0)
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    customer_id INT NOT NULL REFERENCES Customer(customer_id),
    order_date DATE NOT NULL,
    status VARCHAR(20)
);

CREATE TABLE Order_Item (
    order_item_id INT PRIMARY KEY,
    order_id INT NOT NULL REFERENCES Orders(order_id),
    product_id INT NOT NULL REFERENCES Product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

INSERT INTO Customer VALUES
(1,'Aman','Raipur'), (2,'Riya','Bhilai'), (3,'Karan','Durg'),
(4,'Meena','Raipur');

INSERT INTO Product VALUES
(101,'Keyboard','Electronics',800),
(102,'Mouse','Electronics',400),
(103,'Notebook','Stationery',60),
(104,'Bottle','Lifestyle',250),
(105,'Monitor','Electronics',7000);

INSERT INTO Orders VALUES
(1001,1,'2026-01-10','Delivered'),
(1002,2,'2026-01-15','Delivered'),
(1003,1,'2026-02-05','Delivered'),
(1004,3,'2026-02-20','Pending');

INSERT INTO Order_Item VALUES
(1,1001,101,1,800), (2,1001,102,2,400),
(3,1002,103,5,60), (4,1002,104,2,250),
(5,1003,105,1,7000), (6,1004,101,1,800);

SELECT c.customer_id, c.customer_name,
       COALESCE(SUM(oi.quantity * oi.unit_price),0) AS total_spending
FROM Customer c
LEFT JOIN Orders o ON o.customer_id = c.customer_id
LEFT JOIN Order_Item oi ON oi.order_id = o.order_id
GROUP BY c.customer_id, c.customer_name
ORDER BY total_spending DESC;

SELECT p.product_id, p.product_name
FROM Product p
LEFT JOIN Order_Item oi ON oi.product_id = p.product_id
WHERE oi.product_id IS NULL;

SELECT o.order_id, SUM(oi.quantity * oi.unit_price) AS order_value
FROM Orders o JOIN Order_Item oi ON oi.order_id = o.order_id
GROUP BY o.order_id
ORDER BY order_value DESC
LIMIT 1;

SELECT DATE_TRUNC('month', o.order_date)::DATE AS month,
       SUM(oi.quantity * oi.unit_price) AS revenue
FROM Orders o JOIN Order_Item oi ON oi.order_id = o.order_id
GROUP BY DATE_TRUNC('month', o.order_date)
ORDER BY month;

SELECT p.category, SUM(oi.quantity * oi.unit_price) AS category_sales
FROM Product p JOIN Order_Item oi ON oi.product_id = p.product_id
GROUP BY p.category
ORDER BY category_sales DESC;

WITH customer_totals AS (
    SELECT c.customer_id, c.customer_name,
           COALESCE(SUM(oi.quantity * oi.unit_price),0) AS total_spending
    FROM Customer c
    LEFT JOIN Orders o ON o.customer_id = c.customer_id
    LEFT JOIN Order_Item oi ON oi.order_id = o.order_id
    GROUP BY c.customer_id, c.customer_name
)
SELECT *
FROM customer_totals ct
WHERE ct.total_spending > (SELECT AVG(total_spending) FROM customer_totals);

SELECT o.order_id, c.customer_name, p.product_name,
       oi.quantity, oi.unit_price
FROM Orders o
INNER JOIN Customer c ON c.customer_id = o.customer_id
INNER JOIN Order_Item oi ON oi.order_id = o.order_id
INNER JOIN Product p ON p.product_id = oi.product_id;

SELECT p.category, SUM(oi.quantity * oi.unit_price) AS sales
FROM Product p JOIN Order_Item oi ON oi.product_id = p.product_id
GROUP BY p.category
HAVING SUM(oi.quantity * oi.unit_price) > 500;

SELECT product_name, price
FROM Product
WHERE price > (SELECT AVG(price) FROM Product);
