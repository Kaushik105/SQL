CREATE DATABASE IF NOT EXISTS assignment_07;

USE assignment_07;

-- A
CREATE TABLE CUSTOMER (
  Customer_ID INT PRIMARY KEY,
  Customer_Name VARCHAR(100),
  City VARCHAR(50),
  Email VARCHAR(100),
  Phone VARCHAR(10)
);

CREATE TABLE ORDERS (
  Order_ID INT PRIMARY KEY,
  Customer_ID INT,
  Order_Date DATE,
  Product_Name VARCHAR(100),
  Quantity INT,
  Unit_Price INT,
  Payment_Mode VARCHAR(30),
  Order_Status VARCHAR(30),
  FOREIGN KEY (Customer_ID) REFERENCES CUSTOMER(Customer_ID)
);

INSERT INTO
  CUSTOMER
VALUES
  (1, 'Aarav', 'Pune', 'aarav@mail.com', '9876543210'),
  (2, 'Riya', 'Delhi', 'riya@mail.com', '9876543211'),
  (3, 'Kabir', 'Mumbai', 'kabir@mail.com', '9876543212'),
  (4, 'Neha', 'Jaipur', 'neha@mail.com', '9876543213'),
  (5, 'Rohan', 'Surat', 'rohan@mail.com', '9876543214'),
  (6, 'Meera', 'Chennai', 'meera@mail.com', '9876543215'),
  (7, 'Arjun', 'Noida', 'arjun@mail.com', '9876543216'),
  (8, 'Ananya', 'Kolkata', 'ananya@mail.com', '9876543217'),
  (9, 'Vikram', 'Indore', 'vikram@mail.com', '9876543218'),
  (10, 'Priya', 'Bhopal', 'priya@mail.com', '9876543219');

INSERT INTO
  ORDERS
VALUES
  (101, 1, '2025-03-05', 'Earbuds', 2, 1500, 'UPI', 'Delivered'),
  (102, 2, '2025-03-12', 'Smartwatch', 1, 2000, 'UPI', 'Delivered'),
  (103, 1, '2025-02-18', 'Mouse', 3, 500, 'UPI', 'Delivered'),
  (104, 3, '2024-03-10', 'Keyboard', 2, 750, 'UPI', 'Delivered'),
  (105, 4, '2025-03-20', 'Monitor', 1, 3000, 'Card', 'Shipped'),
  (106, 5, '2025-04-02', 'USB Hub', 2, 1000, 'Card', 'Delivered'),
  (107, 2, '2025-02-25', 'Cable', 4, 500, 'Card', 'Cancelled'),
  (108, 6, '2024-03-22', 'Webcam', 1, 1000, 'Card', 'Delivered'),
  (109, 7, '2025-01-15', 'Stand', 2, 400, 'Cash', 'Delivered'),
  (110, 3, '2025-04-10', 'Charger', 1, 600, 'Cash', 'Pending');

-- B
SELECT * FROM ORDERS WHERE MONTH(Order_Date) = 3 and YEAR(Order_Date)=2025;
-- C
SELECT Order_ID, Quantity*Unit_Price AS Total FROM ORDERS;
-- D
SELECT Payment_Mode,SUM(Quantity*Unit_Price) AS Total_Sales, COUNT(*) AS Cnt FROM ORDERS GROUP BY Payment_Mode HAVING Cnt > 2; 
-- E
SELECT C.* FROM CUSTOMER AS C WHERE EXISTS (
  SELECT 1 FROM ORDERS AS O WHERE O.Customer_ID = C.Customer_ID
);

SELECT C.* FROM CUSTOMER AS C WHERE NOT EXISTS (
  SELECT 1 FROM ORDERS AS O WHERE O.Customer_ID = C.Customer_ID
);