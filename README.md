# Online-Bookstore-SQL-Project
Overview:
The Online Bookstore SQL Project is a database management system built using SQL to simulate an online bookstore. It manages books, authors, customers, orders, payments, and inventory efficiently. The project demonstrates relational database design, normalization, and implementation of queries for real-world bookstore operations.

🎯 Features:
📕 Book Management – Store details like title, author, genre, price, and stock.
👤 Customer Management – Maintain customer profiles and purchase history.
🛒 Order Processing – Track orders, payments, and order status.
📊 Reports & Analytics – Generate sales reports, bestsellers, and quarterly performance.
🔒 Data Integrity – Use primary keys, foreign keys, and constraints to ensure consistency.

🛠️ Tech Stack:
Database: PostgreSQL / SQL Server
Languages: SQL (DDL, DML, Joins, Subqueries, Views, Stored Procedures)
Tools: pgAdmin4

📂 Database Schema:
Books (BookID, Title, AuthorID, Genre, Price, Stock)
Authors (AuthorID, Name, Bio)
Customers (CustomerID, Name, Email, Phone, Address)
Orders (OrderID, CustomerID, OrderDate, TotalAmount)
OrderDetails (OrderDetailID, OrderID, BookID, Quantity)
Payments (PaymentID, OrderID, PaymentDate, Amount, Method)

📌 Sample Queries:
Retrieve all available books under a specific genre.
Find the top 5 bestselling books of the quarter.
Generate a sales report grouped by month.
Identify customers with the highest purchase frequency.
