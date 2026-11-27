-- ============================================================================
-- Week 7 Assignment: Database Design and Normalization
-- File: answer.sql
-- Dialect: MySQL
-- ============================================================================

-- ----------------------------------------------------------------------------
-- Question 1: Achieving First Normal Form (1NF)
-- Problem: ProductDetail stores comma-separated multiple values in the
--          Products column, violating 1NF atomicity.
-- Solution: Create a normalized 1NF table where each row holds a single
--           atomic product value for a given order, and insert all rows.
-- ----------------------------------------------------------------------------
CREATE TABLE ProductDetail_1NF (
    OrderID INT NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    Product VARCHAR(100) NOT NULL,
    PRIMARY KEY (OrderID, Product)
);

INSERT INTO ProductDetail_1NF (OrderID, CustomerName, Product) VALUES
    (101, 'John Doe', 'Laptop'),
    (101, 'John Doe', 'Mouse'),
    (102, 'Jane Smith', 'Tablet'),
    (102, 'Jane Smith', 'Keyboard'),
    (102, 'Jane Smith', 'Mouse'),
    (103, 'Emily Clark', 'Phone');

-- ----------------------------------------------------------------------------
-- Question 2: Achieving Second Normal Form (2NF)
-- Problem: OrderDetails has composite key (OrderID, Product), but CustomerName
--          depends only on OrderID (a partial dependency), violating 2NF.
-- Solution: Split into Orders (keyed by OrderID) and OrderItems (keyed by
--           (OrderID, Product) with a foreign key referencing Orders).
-- ----------------------------------------------------------------------------
CREATE TABLE Orders (
    OrderID INT NOT NULL,
    CustomerName VARCHAR(100) NOT NULL,
    PRIMARY KEY (OrderID)
);

CREATE TABLE OrderItems (
    OrderID INT NOT NULL,
    Product VARCHAR(100) NOT NULL,
    Quantity INT NOT NULL,
    PRIMARY KEY (OrderID, Product),
    CONSTRAINT fk_orderitems_orders
        FOREIGN KEY (OrderID) REFERENCES Orders(OrderID)
        ON UPDATE CASCADE
        ON DELETE RESTRICT
);

INSERT INTO Orders (OrderID, CustomerName) VALUES
    (101, 'John Doe'),
    (102, 'Jane Smith'),
    (103, 'Emily Clark');

INSERT INTO OrderItems (OrderID, Product, Quantity) VALUES
    (101, 'Laptop', 2),
    (101, 'Mouse', 1),
    (102, 'Tablet', 3),
    (102, 'Keyboard', 1),
    (102, 'Mouse', 2),
    (103, 'Phone', 1);
