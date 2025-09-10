--Create database
CREATE DATABASE OnlineBookstore;

--Switch to the database
\c OnlineBookstore;

--Create tables
DROP TABLE IF EXISTS Books;
CREATE TABLE Books(
	Book_Id SERIAL PRIMARY KEY,
	Title VARCHAR(100),
	Author VARCHAR(100),
	Genre VARCHAR(50),
	Published_Year INT,
	Price NUMERIC(10,2),
	Stock INT
);

DROP TABLE IF EXISTS customers;
CREATE TABLE customers(
	Customer_Id SERIAL PRIMARY KEY,
	Name VARCHAR(100),
	Email VARCHAR(100),
	Phone VARCHAR(15),
	City VARCHAR(50),
	Country VARCHAR(150)
);

DROP TABLE IF EXISTS orders;
CREATE TABLE Orders(
	Order_Id SERIAL PRIMARY KEY,
	Customer_Id INT REFERENCES Customers(Customer_Id),
	Book_Id INT REFERENCES Books(Book_Id),
	Order_Date DATE,
	Quantity INT,
	Total_Amount NUMERIC(10,2)
);

SELECT * FROM Books;
SELECT * FROM Customers;
SELECT * FROM Orders;

--Import data into books table 
COPY Books(Book_Id, Title, Author, Genre, Published_Year, Price, Stock)
FROM 'C:\Users\dell\OneDrive\Desktop\EXCEL SHEETS\Books.csv'
DELIMITER ','
CSV HEADER;

--Import data into Customers table 
COPY Customers(Customer_Id, Name, Email, Phone, City, Country)
FROM 'C:\Users\dell\OneDrive\Desktop\EXCEL SHEETS\Customers.csv'
DELIMITER ','
CSV HEADER;

--Import data into orders table 
COPY Orders(Order_Id, Customer_Id, Book_Id, Order_Date, Quantity, Total_Amount)
FROM 'C:\Users\dell\OneDrive\Desktop\EXCEL SHEETS\Orders.csv'
DELIMITER ','
CSV HEADER;

--Retrieves all books in the "Fiction" Genre:
SELECT * FROM Books
WHERE Genre='Fiction';

--Basic Queries-
--Find books published after the year 1950:
SELECT * FROM Books
WHERE Published_Year>1950;

--List all customers from the Canada:
SELECT * FROM Customers
WHERE country = 'Canada';

-- Show orders placed in November 2023:
SELECT * FROM Orders
WHERE order_date BETWEEN '2023-11-01' AND '2023-11-30';

--Retrieve the total stock of books available:
SELECT SUM(stock) AS Total_stock
FROM Books;

--Find the details of the most expensive books:
SELECT * FROM Books
ORDER BY Price DESC 
LIMIT 1;

--Show all customers who ordered more than 1 quantity of a book:
SELECT * FROM Orders
WHERE quantity>1;

--Retrieve all oredrs where the total amount exceeds $20:
SELECT * FROM Orders
WHERE total_amount>20;

--List all genres available in the books table:
SELECT DISTINCT genre FROM Books;

-- Find the book with the lowest stock:
SELECT * FROM Books 
ORDER BY stock
LIMIT 1;

--Calculate the total revenue generated from all orders:
SELECT SUM(total_amount) AS Revenue 
FROM Orders;

--Advance Queries-
--Retrieve the total number of books sold for each genre:
SELECT * FROM Orders;

SELECT b.Genre, SUM(o.Quantity) AS Total_Books_sold 
FROM Orders o
JOIN Books b
ON o.book_id=b.book_id
GROUP BY b.Genre;

--Find the average price of books in the "Fantasy" genre:
SELECT AVG(Price) AS Average_price
FROM Books
WHERE Genre='Fantasy';

--List customers who hve placed at least 2 orders:
SELECT o.customer_id, c.name, COUNT(o.Order_id) AS Order_count
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY o.customer_id, c.name
HAVING COUNT(Order_id)>=2;

--Find the most frequently ordered book:
SELECT o.Book_id,b.title, COUNT(o.order_id) AS Order_count
FROM Orders o
JOIN Books b ON o.book_id=b.book_id
GROUP BY o.Book_id, b.title
ORDER BY Order_count DESC LIMIT 1;

--Show the top 3 most expensive books of 'Fantasy' Genre:
SELECT * FROM Books
WHERE Genre='Fantasy'
ORDER BY price DESC LIMIT 3;

--Retrieve the total quantity of books sold by each author:
SELECT b.author, SUM(o.quantity) AS Total_books_sold
FROM Orders o
JOIN books b ON o.book_id=b.book_id
GROUP BY b.author;

--List the cities where customres who spent over $30 are located:
SELECT DISTINCT c.city, Total_amount
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
WHERE o.Total_amount>30;

--Find the customer who spent the most on orders:
SELECT c.customer_id, c.name, SUM(O.Total_amount) AS Total_spent
FROM Orders o
JOIN Customers c ON o.customer_id=c.customer_id
GROUP BY c.customer_id, c.name
ORDER BY Total_spent DESC LIMIT 1;

--Calculate the stock remaning after fulfilling all orders:
SELECT b.book_id, b.title, b.stock, COALESCE(SUM(o.quantity),0) AS Order_quantity,
	b.stock-COALESCE(SUM(o.quantity),0) AS Remaining_quantity
FROM Books b
LEFT JOIN Orders o ON  b.book_id=o.book_id
GROUP BY b.book_id
ORDER BY b.book_id;


