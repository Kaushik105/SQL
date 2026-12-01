CREATE DATABASE IF NOT EXISTS assignment_06;

USE assignment_06;

-- A
CREATE TABLE PRODUCT (
  Product_ID INT PRIMARY KEY,
  Product_Name VARCHAR(100),
  Category VARCHAR(50),
  Price INT CHECK (Price > 0),
  Stock_Quantity INT CHECK (Stock_Quantity >= 0),
  Brand VARCHAR(50),
  Discount_Percentage INT
);

CREATE TABLE CUSTOMER (
  Customer_ID INT PRIMARY KEY,
  Customer_Name VARCHAR(100),
  Email VARCHAR(100) UNIQUE,
  Phone VARCHAR(10),
  City VARCHAR(50),
  Registration_Date DATE
);

INSERT INTO
  PRODUCT
VALUES
  (
    1,
    'Earbuds',
    'Electronics',
    1500,
    10,
    'Boat',
    10
  ),
  (
    2,
    'Smartwatch',
    'Electronics',
    2000,
    5,
    'Noise',
    20
  ),
  (
    3,
    'USB Hub',
    'Electronics',
    1000,
    10,
    'Portronics',
    10
  ),
  (
    4,
    'Monitor',
    'Electronics',
    2500,
    20,
    'Dell',
    10
  ),
  (
    5,
    'Denim Jacket',
    'Clothing',
    1200,
    15,
    'Levis',
    25
  ),
  (
    6,
    'Cotton Shirt',
    'Clothing',
    800,
    30,
    'Allen',
    10
  ),
  (7, 'T-Shirt', 'Clothing', 400, 12, 'Puma', 0),
  (8, 'SQL Guide', 'Books', 300, 40, 'OReilly', 10),
  (
    9,
    'Python Book',
    'Books',
    600,
    25,
    'NoStarch',
    15
  ),
  (10, 'Algorithms', 'Books', 900, 8, 'MIT', 20);

INSERT INTO
  CUSTOMER
VALUES
  (
    1,
    'Aarav',
    'aarav@mail.com',
    '9876543210',
    'Pune',
    '2023-03-10'
  ),
  (
    2,
    'Riya',
    'riya@mail.com',
    '9876543211',
    'Delhi',
    '2023-07-22'
  ),
  (
    3,
    'Kabir',
    'kabir@mail.com',
    '9876543212',
    'Mumbai',
    '2023-11-05'
  ),
  (
    4,
    'Neha',
    'neha@mail.com',
    '9876543213',
    'Jaipur',
    '2024-01-15'
  ),
  (
    5,
    'Rohan',
    'rohan@mail.com',
    '9876543214',
    'Surat',
    '2024-05-18'
  ),
  (
    6,
    'Meera',
    'meera@mail.com',
    '9876543215',
    'Chennai',
    '2024-08-20'
  ),
  (
    7,
    'Arjun',
    'arjun@mail.com',
    '9876543216',
    'Noida',
    '2024-12-01'
  ),
  (
    8,
    'Ananya',
    'ananya@mail.com',
    '9876543217',
    'Kolkata',
    '2025-01-10'
  ),
  (
    9,
    'Vikram',
    'vikram@mail.com',
    '9876543218',
    'Indore',
    '2025-02-14'
  ),
  (
    10,
    'Priya',
    'priya@mail.com',
    '9876543219',
    'Bhopal',
    '2025-03-01'
  );

-- B
SELECT
  *
FROM
  PRODUCT
WHERE
  Price > 1000
  AND Stock_Quantity < 20;

-- C
SELECT
  Product_ID,
  Product_Name,
  Price,
  Price * Discount_Percentage / 100 AS Discount_Amount,
  Price - (Price * Discount_Percentage / 100) AS Final_Price
FROM
  PRODUCT;

-- D
SELECT
  COUNT(*),
  MIN(Price),
  MAX(Price),
  AVG(Price),
  Category
FROM
  PRODUCT
GROUP BY
  Category;

-- E
UPDATE
  PRODUCT
SET
  Stock_Quantity = 40
WHERE
  Product_ID = 1;

DELETE FROM
  CUSTOMER
WHERE
  Registration_Date < '2024-01-01';