DROP TABLE IF EXISTS Order_Item CASCADE;
DROP TABLE IF EXISTS Orders CASCADE;
DROP TABLE IF EXISTS Product CASCADE;
DROP TABLE IF EXISTS Customer CASCADE;

CREATE TABLE Customer (
    customer_id INT PRIMARY KEY,
    customer_name VARCHAR(100) NOT NULL,
    customer_city VARCHAR(80) NOT NULL
);

CREATE TABLE Orders (
    order_id INT PRIMARY KEY,
    order_date DATE NOT NULL,
    customer_id INT NOT NULL REFERENCES Customer(customer_id)
);

CREATE TABLE Product (
    product_id INT PRIMARY KEY,
    product_name VARCHAR(100) NOT NULL,
    unit_price NUMERIC(10,2) NOT NULL CHECK (unit_price >= 0)
);

CREATE TABLE Order_Item (
    order_id INT REFERENCES Orders(order_id),
    product_id INT REFERENCES Product(product_id),
    quantity INT NOT NULL CHECK (quantity > 0),
    PRIMARY KEY(order_id, product_id)
);

INSERT INTO Customer VALUES
(1,'Aman','Raipur'), (2,'Riya','Bhilai');

INSERT INTO Orders VALUES
(1001,'2026-12-01',1), (1002,'2026-12-02',2);

INSERT INTO Product VALUES
(501,'Keyboard',800), (502,'Mouse',400);

INSERT INTO Order_Item VALUES
(1001,501,1), (1001,502,2), (1002,501,1);

SELECT o.order_id, o.order_date, c.customer_name, c.customer_city,
       p.product_name, p.unit_price, oi.quantity
FROM Orders o
JOIN Customer c ON c.customer_id = o.customer_id
JOIN Order_Item oi ON oi.order_id = o.order_id
JOIN Product p ON p.product_id = oi.product_id
ORDER BY o.order_id;

SELECT order_id, product_id, COUNT(*)
FROM Order_Item
GROUP BY order_id, product_id
HAVING COUNT(*) > 1;
