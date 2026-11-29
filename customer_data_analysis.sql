CREATE DATABASE CustomerAnalysis;
USE CustomerAnalysis;
CREATE TABLE Customers (Customer_ID INT PRIMARY KEY,Customer_Name VARCHAR(100),City VARCHAR(50),Age INT,Gender VARCHAR(10),Total_Spent DECIMAL(10,2));
INSERT INTO Customers
(Customer_ID, Customer_Name, City, Age, Gender, Total_Spent)
VALUES(1, 'Rahul', 'Vijayawada', 24, 'Male', 12500.00),(2, 'Priya', 'Hyderabad', 28, 'Female', 18500.00),(3, 'Arjun', 'Guntur', 32, 'Male', 9800.00),(4, 'Sneha', 'Visakhapatnam', 26, 'Female', 22000.00),
(5, 'Kiran', 'Vijayawada', 35, 'Male', 15750.00),(6, 'Anjali', 'Hyderabad', 29, 'Female', 19800.00),(7, 'Ravi', 'Guntur', 41, 'Male', 8500.00),(8, 'Pooja', 'Visakhapatnam', 23, 'Female', 14200.00),(9, 'Vamsi', 'Hyderabad', 31, 'Male', 24500.00),(10, 'Divya', 'Vijayawada', 27, 'Female', 17600.00);
SELECT * FROM Customers;
SELECT COUNT(*) AS Total_Customers FROM Customers;
SELECT Customer_Name,Total_Spent FROM Customers ORDER BY Total_Spent DESC LIMIT 1;
SELECT AVG(Total_Spent) AS Average_Spending FROM Customers;
SELECT City, COUNT(*) AS Customer_Count FROM Customers GROUP BY City ORDER BY Customer_Count DESC;
SELECT City, SUM(Total_Spent) AS Total_Sales FROM Customers GROUP BY City ORDER BY Total_Sales DESC;
SELECT Gender, SUM(Total_Spent) AS Total_Spending FROM Customers GROUP BY Gender;
SELECT Customer_Name, City, Total_Spent FROM Customers ORDER BY Total_Spent DESC LIMIT 3;
SELECT Customer_Name, City, Total_Spent FROM Customers WHERE Total_Spent > 15000 ORDER BY Total_Spent DESC;