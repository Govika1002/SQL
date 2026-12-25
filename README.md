# Sql
Library Management System (MySQL)


Overview

This project is a relational database implementation for a Library Management System built in MySQL. It uses three relational datasets (Book.csv, Members.csv, and Issued.csv) to analyze library inventory, member activity, book issuance history, overdue returns, and fine collections through structured SQL queries.

Database Schema & Files

• Book.csv: Stores book records (BookID, Title, Category, Price, Available).
• Members.csv: Contains registered library member details (MemberID, Name, City, JoinDate).
• Issued.csv: Tracks book borrowing transactions (MemberID, BookID, IssueDate, DueDate, ReturnDate, Fine).
• Project.sql: Contains the complete SQL script organized by query concepts and business logic.

SQL Concepts & Query Highlights (Project.sql)

• Filtering (SELECT + WHERE): Filter books by category (e.g., Programming), price ranges (BETWEEN), availability status, and members by city, join date, or name patterns (LIKE).
• Multi-Table Joins (INNER JOIN & LEFT JOIN): Track which members borrowed specific books, identify overdue returns (ReturnDate > DueDate), calculate total fines per member, and find unissued available books.
• Aggregations (GROUP BY + HAVING): Analyze book counts and average prices by category, member distribution across cities, most frequently borrowed books, and members exceeding fine thresholds.
• Sorting & Pagination (ORDER BY + LIMIT / OFFSET): Identify top fine payers, newest members, cheapest books, and the second-most expensive book.
• Subqueries: Dynamically query books priced above average, find the most active borrower, identify inactive members, and locate the earliest joined member's borrowing history.
• Data Manipulation (UPDATE & DELETE): Automatically update book availability upon return, apply a 10% price increase to specific categories, and clean up zero-fine returned records.

How to Run

1. Open MySQL Workbench or the MySQL command-line client.
2. Create and select the database:sql
CREATE DATABASE project;
USE project;
Use code with caution.
3. Import Book.csv, Members.csv, and Issued.csv into tables named book, members, and issued.
4. Open and execute Project.sql to run the queries.
