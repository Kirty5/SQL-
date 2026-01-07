#SQL Practical Questions
#Q6.Create a database named ECommerceDB and perform the following
#A6.
CREATE DATABASE ECommerceDB;
USE ECommerceDB;
#Categories Table:
CREATE TABLE Categories (
    CategoryID INT PRIMARY KEY,
    CategoryName VARCHAR(50) NOT NULL UNIQUE
);
#Products Table
CREATE TABLE Products (
    ProductID INT PRIMARY KEY,
    ProductName VARCHAR(100) NOT NULL UNIQUE,
    CategoryID INT,
    Price DECIMAL(10,2) NOT NULL,
    StockQuantity INT,
    FOREIGN KEY (CategoryID) REFERENCES Categories(CategoryID)
);
#Customers Table
CREATE TABLE Customers (
    CustomerID INT PRIMARY KEY,
    CustomerName VARCHAR(100) NOT NULL,
    Email VARCHAR(100) UNIQUE,
    JoinDate DATE
);
#Orderstable:
CREATE TABLE Orders (
    OrderID INT PRIMARY KEY,
    CustomerID INT,
    OrderDate DATE NOT NULL,
    TotalAmount DECIMAL(10,2),
    FOREIGN KEY (CustomerID) REFERENCES Customers(CustomerID)
);
#insert records:
INSERT INTO Categories VALUES
(1,'Electronics'),(2,'Books'),(3,'Home Goods'),(4,'Apparel');

INSERT INTO Products VALUES
(101,'Laptop Pro',1,1200.00,50),
(102,'SQL Handbook',2,45.50,200),
(103,'Smart Speaker',1,99.99,150),
(104,'Coffee Maker',3,75.00,80),
(105,'Novel: The Great SQL',2,25.00,120),
(106,'Wireless Earbuds',1,150.00,100),
(107,'Blender X',3,120.00,60),
(108,'T-Shirt Casual',4,20.00,300);

INSERT INTO Customers VALUES
(1,'Alice Wonderland','alice@example.com','2023-01-10'),
(2,'Bob the Builder','bob@example.com','2022-11-25'),
(3,'Charlie Chaplin','charlie@example.com','2023-03-01'),
(4,'Diana Prince','diana@example.com','2021-04-26');

INSERT INTO Orders VALUES
(1001,1,'2023-04-26',1245.50),
(1002,2,'2023-10-12',99.99),
(1003,1,'2023-07-01',145.00),
(1004,3,'2023-01-14',150.00),
(1005,2,'2023-09-24',120.00),
(1006,1,'2023-06-19',20.00);

#"Q7.Generate a report showing CustomerName, Email, and theTotalNumberofOrders for each customer. Include customers who have not placed
any orders, in which case their TotalNumberofOrders should be 0. Order the results
by CustomerName#.

#A7.
USE ECommerceDB;
SELECT 
    c.CustomerName,
    c.Email,
    COUNT(o.OrderID) AS TotalNumberOfOrders
FROM Customers c
LEFT JOIN Orders o
ON c.CustomerID = o.CustomerID
GROUP BY c.CustomerName, c.Email
ORDER BY c.CustomerName;

#Q8.Retrieve Product Information with Category: Write a SQL query todisplay the ProductName, Price, StockQuantity, and CategoryName for all
products. Order the results by CategoryName and then ProductName alphabetically.#

#A8.
SELECT 
    p.ProductName,
    p.Price,
    p.StockQuantity,
    c.CategoryName
FROM Products p
JOIN Categories c
ON p.CategoryID = c.CategoryID
ORDER BY c.CategoryName, p.ProductName;

#Q9.Write a SQL query that uses a Common Table Expression (CTE) and aWindow Function (specifically ROW_NUMBER() or RANK()) to display the
CategoryName, ProductName, and Price for the top 2 most expensive products in
each CategoryName.

#A9.
WITH RankedProducts AS (
    SELECT 
        c.CategoryName,
        p.ProductName,
        p.Price,
        ROW_NUMBER() OVER (
            PARTITION BY c.CategoryName 
            ORDER BY p.Price DESC
        ) AS rn
    FROM Products p
    JOIN Categories c
    ON p.CategoryID = c.CategoryID
)
SELECT CategoryName, ProductName, Price
FROM RankedProducts
WHERE rn <= 2;

#Q10.You are hired as a data analyst by Sakila Video Rentals, a global movie
rental company. The management team is looking to improve decision-making by
analyzing existing customer, rental, and inventory data.
Using the Sakila database, answer the following business questions to support key strategic
initiatives.
#Tasks & Questions:
1. Identify the top 5 customers based on the total amount they’ve spent. Include customer
name, email, and total amount spent.
2. Which 3 movie categories have the highest rental counts? Display the category name
and number of times movies from that category were rented.
3. Calculate how many films are available at each store and how many of those have
never been rented.
4. Show the total revenue per month for the year 2023 to analyze business seasonality.
5. Identify customers who have rented more than 10 times in the last 6 months.

#A10.
CREATE DATABASE sakila;
USE sakila;

CREATE TABLE customer (
    customer_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    email VARCHAR(100)
);

CREATE TABLE store (
    store_id INT PRIMARY KEY
);

CREATE TABLE category (
    category_id INT PRIMARY KEY,
    name VARCHAR(50)
);

CREATE TABLE film (
    film_id INT PRIMARY KEY,
    title VARCHAR(100)
);

CREATE TABLE film_category (
    film_id INT,
    category_id INT,
    FOREIGN KEY (film_id) REFERENCES film(film_id),
    FOREIGN KEY (category_id) REFERENCES category(category_id)
);

CREATE TABLE inventory (
    inventory_id INT PRIMARY KEY,
    film_id INT,
    store_id INT,
    FOREIGN KEY (film_id) REFERENCES film(film_id),
    FOREIGN KEY (store_id) REFERENCES store(store_id)
);

CREATE TABLE rental (
    rental_id INT PRIMARY KEY,
    rental_date DATE,
    inventory_id INT,
    customer_id INT,
    FOREIGN KEY (inventory_id) REFERENCES inventory(inventory_id),
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

CREATE TABLE payment (
    payment_id INT PRIMARY KEY,
    customer_id INT,
    amount DECIMAL(6,2),
    payment_date DATE,
    FOREIGN KEY (customer_id) REFERENCES customer(customer_id)
);

INSERT INTO customer VALUES
(1,'Alice','Smith','alice@gmail.com'),
(2,'Bob','Brown','bob@gmail.com'),
(3,'Charlie','Jones','charlie@gmail.com'),
(4,'Diana','Prince','diana@gmail.com'),
(5,'Edward','Stone','edward@gmail.com');

INSERT INTO store VALUES (1),(2);

INSERT INTO category VALUES
(1,'Action'),
(2,'Comedy'),
(3,'Drama'),
(4,'Horror');

INSERT INTO film VALUES
(1,'Fast Action'),
(2,'Laugh Out Loud'),
(3,'Deep Drama'),
(4,'Scary Night'),
(5,'Action Reloaded');

INSERT INTO film_category VALUES
(1,1),(2,2),(3,3),(4,4),(5,1);

INSERT INTO inventory VALUES
(1,1,1),
(2,2,1),
(3,3,2),
(4,4,2),
(5,5,1);

INSERT INTO rental VALUES
(1,'2024-10-01',1,1),
(2,'2024-10-05',2,1),
(3,'2024-11-10',3,2),
(4,'2024-11-15',4,3),
(5,'2024-12-01',5,1),
(6,'2024-12-05',1,1),
(7,'2024-12-10',2,1),
(8,'2024-12-15',3,1),
(9,'2024-12-18',4,1),
(10,'2024-12-20',5,1),
(11,'2024-12-22',1,1);

INSERT INTO payment VALUES
(1,1,5.99,'2023-01-15'),
(2,1,7.99,'2023-02-10'),
(3,2,4.99,'2023-03-05'),
(4,3,6.99,'2023-04-20'),
(5,4,8.99,'2023-05-25'),
(6,1,9.99,'2023-06-15'),
(7,1,10.99,'2023-07-18');

#1.Top 5 Customers by Amount Spent
SELECT 
    c.first_name,
    c.last_name,
    c.email,
    SUM(p.amount) AS total_spent
FROM customer c
JOIN payment p ON c.customer_id = p.customer_id
GROUP BY c.customer_id
ORDER BY total_spent DESC
LIMIT 5;

#2.Top 3 Categories by Rental Count
SELECT 
    cat.name AS category_name,
    COUNT(r.rental_id) AS rental_count
FROM category cat
JOIN film_category fc ON cat.category_id = fc.category_id
JOIN inventory i ON fc.film_id = i.film_id
JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY cat.name
ORDER BY rental_count DESC
LIMIT 3;

#3.Films Per Store & Never Rented
SELECT 
    s.store_id,
    COUNT(i.inventory_id) AS total_films,
    SUM(CASE WHEN r.rental_id IS NULL THEN 1 ELSE 0 END) AS never_rented
FROM store s
JOIN inventory i ON s.store_id = i.store_id
LEFT JOIN rental r ON i.inventory_id = r.inventory_id
GROUP BY s.store_id;

#4.Monthly Revenue for 2023
SELECT 
    MONTH(payment_date) AS month,
    SUM(amount) AS total_revenue
FROM payment
WHERE YEAR(payment_date) = 2023
GROUP BY MONTH(payment_date)
ORDER BY month;

#5.Customers With >10 Rentals in Last 6 Months
SELECT 
    c.customer_id,
    c.first_name,
    c.last_name,
    COUNT(r.rental_id) AS rental_count
FROM customer c
JOIN rental r ON c.customer_id = r.customer_id
WHERE r.rental_date >= DATE_SUB(CURDATE(), INTERVAL 6 MONTH)
GROUP BY c.customer_id
HAVING rental_count > 10;
