CREATE DATABASE IF NOT EXISTS assignment_03;

USE assignment_03;

CREATE TABLE BRANCH(
  Branch_ID INT PRIMARY KEY,
  Branch_Name VARCHAR(50) NOT NULL,
  Branch_City VARCHAR(50) NOT NULL,
  IFSC_Code VARCHAR(50) NOT NULL UNIQUE,
  Manager_Name VARCHAR(100)
);

CREATE TABLE ACCOUNT(
  Account_No VARCHAR(50) PRIMARY KEY,
  Customer_Name VARCHAR(100),
  Account_Type VARCHAR(50),
  Balance INT NOT NULL CHECK(Balance >= 0),
  Opening_Date DATE,
  Branch_ID INT NOT NULL,
  City VARCHAR(50),
  Status VARCHAR(20),
  Foreign Key (Branch_ID) REFERENCES BRANCH(Branch_ID)
);

INSERT INTO
  BRANCH
VALUES
  (1, 'Main', 'Agra', 'BANK0001001', 'R. Mehta'),
  (2, 'Center', 'Pune', 'BANK0001002', 'S. Nair'),
  (3, 'TechPark', 'Delhi', 'BANK0001003', 'A. Rao'),
  (4, 'Station', 'Patna', 'BANK0001004', 'K. Verma'),
  (
    5,
    'HillView',
    'Shimla',
    'BANK0001005',
    'N. Joshi'
  ),
  (6, 'Market', 'Goa', 'BANK0001006', 'P. Das'),
  (7, 'WestEnd', 'Surat', 'BANK0001007', 'V. Shah'),
  (
    8,
    'EastSide',
    'Kolkata',
    'BANK0001008',
    'M. Sen'
  ),
  (
    9,
    'NorthHub',
    'Jaipur',
    'BANK0001009',
    'D. Gill'
  ),
  (
    10,
    'SouthHub',
    'Noida',
    'BANK0001010',
    'T. Iyer'
  );

INSERT INTO
  ACCOUNT
VALUES
  (
    'AC101',
    'Ananya',
    'Savings',
    80000,
    '2022-01-10',
    1,
    'Agra',
    'Active'
  ),
  (
    'AC102',
    'Arjun',
    'Savings',
    60000,
    '2022-03-15',
    1,
    'Shimla',
    'Active'
  ),
  (
    'AC103',
    'Aarav',
    'Current',
    120000,
    '2021-07-20',
    2,
    'Pune',
    'Active'
  ),
  (
    'AC104',
    'Riya',
    'Savings',
    30000,
    '2023-02-05',
    2,
    'Kolkata',
    'Active'
  ),
  (
    'AC105',
    'Kabir',
    'Savings',
    90000,
    '2022-11-12',
    3,
    'Delhi',
    'Inactive'
  ),
  (
    'AC106',
    'Meera',
    'Current',
    10000,
    '2024-01-18',
    3,
    'Jaipur',
    'Active'
  ),
  (
    'AC107',
    'Neha',
    'Savings',
    50000,
    '2023-05-22',
    4,
    'Patna',
    'Active'
  ),
  (
    'AC108',
    'Rohan',
    'Current',
    50000,
    '2023-09-09',
    4,
    'Surat',
    'Active'
  ),
  (
    'AC109',
    'Priya',
    'Fixed',
    75000,
    '2021-12-01',
    5,
    'Noida',
    'Active'
  ),
  (
    'AC110',
    'Vikram',
    'Fixed',
    110000,
    '2020-08-30',
    6,
    'Goa',
    'Closed'
  );

-- B
SELECT
  *
FROM
  ACCOUNT
WHERE
  Balance > 50000
  AND Account_Type = 'Savings'
  AND Status = 'Active';

-- C
SELECT
  *
FROM
  ACCOUNT
WHERE
  Customer_Name LIKE 'A%'
  AND City like '%a';

-- D
SELECT
  Account_Type,
  sum(Balance),
  AVG(Balance),
  COUNT(Balance)
FROM
  ACCOUNT
GROUP BY
  Account_Type;

-- E
SELECT
  B.*
FROM
  ACCOUNT AS A
  INNER JOIN BRANCH AS B ON A.Branch_ID = B.Branch_ID
GROUP BY
  B.Branch_ID,
  B.Branch_Name
HAVING
  SUM(Balance) > 100000;