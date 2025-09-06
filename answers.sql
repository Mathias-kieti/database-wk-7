
USE salesDB;

-- Question 1: Achieving 1NF


DROP TABLE IF EXISTS productdetail_1nf;
CREATE TABLE productdetail_1nf (
    OrderID INT,
    CustomerName VARCHAR(100),
    Product VARCHAR(100)
);

-- Insert transformed rows (each product as a new row)
INSERT INTO productdetail_1nf (OrderID, CustomerName, Product)
VALUES
(101, 'Mathias Kieti', 'Laptop'),
(101, 'Teresiah Njeri', 'Mouse'),
(102, 'Ronald Mutua', 'Tablet'),
(102, 'James Gatheru', 'Keyboard'),
(102, 'Rose Achieng', 'Mouse'),
(103, 'Emily Adhiambo', 'Phone');

-- Verify 1NF
SELECT * FROM productdetail_1nf;



-- Question 2: Achieving 2NF

DROP TABLE IF EXISTS OrdersNF2;
CREATE TABLE OrdersNF2 (
    OrderID INT PRIMARY KEY,
    CustomerName VARCHAR(100)
);

DROP TABLE IF EXISTS OrderProductsNF2;
CREATE TABLE OrderProductsNF2 (
    OrderID INT,
    Product VARCHAR(100),
    Quantity INT,
    FOREIGN KEY (OrderID) REFERENCES OrdersNF2(OrderID)
);

-- Insert data into OrdersNF2
INSERT INTO OrdersNF2 (OrderID, CustomerName)
VALUES
(101, 'Mathias Kieti'),
(102, 'Teresiah Njeri'),
(103, 'Ronald Mutua');

-- Insert data into OrderProductsNF2
INSERT INTO OrderProductsNF2 (OrderID, Product, Quantity)
VALUES
(101, 'Laptop', 2),
(101, 'Mouse', 1),
(102, 'Tablet', 3),
(102, 'Keyboard', 1),
(102, 'Mouse', 2),
(103, 'Phone', 1);

-- Verify 2NF (join the two tables)
SELECT o.OrderID, o.CustomerName, op.Product, op.Quantity
FROM OrdersNF2 o
JOIN OrderProductsNF2 op ON o.OrderID = op.OrderID;


-- Question 3: Achieving 3NF

DROP TABLE IF EXISTS ProductsNF3;
CREATE TABLE ProductsNF3 (
    Product VARCHAR(100) PRIMARY KEY,
    Vendor VARCHAR(100)
);

-- Add sample vendors for products
INSERT INTO ProductsNF3 (Product, Vendor)
VALUES
('Laptop', 'Dell'),
('Mouse', 'Logitech'),
('Tablet', 'Samsung'),
('Keyboard', 'HP'),
('Phone', 'Apple');


SELECT o.OrderID, o.CustomerName, op.Product, op.Quantity, p.Vendor
FROM OrdersNF2 o
JOIN OrderProductsNF2 op ON o.OrderID = op.OrderID
JOIN ProductsNF3 p ON op.Product = p.Product;


