CREATE DATABASE IF NOT EXISTS assignment_02;

use assignment_02;

CREATE TABLE DEPARTMENT(
  Dept_ID INT PRIMARY KEY,
  Dept_Name VARCHAR(100) NOT NULL,
  Location VARCHAR(100),
  Budget INT CHECK(Budget >= 0)
);

CREATE TABLE EMPLOYEE(
  Emp_ID INT PRIMARY KEY,
  Emp_Name VARCHAR(100) NOT NULL,
  Gender VARCHAR(1),
  Designation VARCHAR(50),
  Salary INT NOT NULL CHECK(Salary > 0),
  Joining_Date DATE,
  City VARCHAR(50),
  Dept_ID INT NOT NULL,
  Manager_ID INT,
  Foreign Key (Dept_ID) REFERENCES DEPARTMENT(Dept_ID),
  Foreign Key (Manager_ID) REFERENCES EMPLOYEE(Emp_ID)
);

INSERT INTO
  DEPARTMENT
VALUES
  (1, 'Exec', 'Mumbai', 900000),
  (2, 'IT', 'Pune', 800000),
  (3, 'HR', 'Delhi', 400000),
  (4, 'Sales', 'Mumbai', 600000),
  (5, 'Finance', 'Chennai', 500000),
  (6, 'Marketing', 'Pune', 450000),
  (7, 'Operations', 'Jaipur', 550000),
  (8, 'Legal', 'Delhi', 300000),
  (9, 'R&D', 'Bengaluru', 750000),
  (10, 'Support', 'Noida', 250000);

INSERT INTO
  EMPLOYEE
VALUES
  (
    1,
    'Aarav Mehta',
    'M',
    'Director',
    90000,
    '2020-01-10',
    'Mumbai',
    1,
    NULL
  ),
  (
    2,
    'Neha Kapoor',
    'F',
    'Manager',
    90000,
    '2021-03-15',
    'Pune',
    2,
    1
  ),
  (
    3,
    'Riya Sen',
    'F',
    'Manager',
    75000,
    '2021-06-01',
    'Delhi',
    3,
    1
  ),
  (
    4,
    'Kabir Das',
    'M',
    'Developer',
    75000,
    '2022-02-20',
    'Pune',
    2,
    2
  ),
  (
    5,
    'Rohan Verma',
    'M',
    'Developer',
    55000,
    '2022-07-12',
    'Pune',
    2,
    2
  ),
  (
    6,
    'Pooja Nair',
    'F',
    'Manager',
    38000,
    '2023-01-05',
    'Mumbai',
    4,
    3
  ),
  (
    7,
    'Vikram Joshi',
    'M',
    'Developer',
    40000,
    '2023-04-18',
    'Chennai',
    5,
    2
  ),
  (
    8,
    'Ananya Iyer',
    'F',
    'Analyst',
    50000,
    '2023-08-22',
    'Chennai',
    5,
    3
  ),
  (
    9,
    'Arjun Gill',
    'M',
    'Developer',
    48000,
    '2024-01-14',
    'Pune',
    6,
    6
  ),
  (
    10,
    'Meera Roy',
    'F',
    'Tester',
    32000,
    '2024-05-09',
    'Jaipur',
    7,
    6
  );

-- B
SELECT
  *
FROM
  EMPLOYEE
WHERE
  Salary > 40000
  AND (
    Designation = 'Manager'
    OR Designation = 'Developer'
  );

-- C
SELECT
  UPPER(Emp_Name) AS Name,
  Salary * 12 AS Annual_Salary
FROM
  EMPLOYEE;

-- D
SELECT
  *
FROM
  EMPLOYEE
WHERE
  Salary = (
    SELECT
      MAX(Salary)
    FROM
      EMPLOYEE
    WHERE
      Salary < (
        SELECT
          MAX(Salary)
        FROM
          EMPLOYEE
      )
  );

-- E
SELECT
  E.Emp_Name,
  D.Dept_Name
FROM
  EMPLOYEE AS E
  INNER JOIN DEPARTMENT AS D ON E.Dept_ID = D.Dept_ID;

SELECT
  D.Dept_Name
FROM
  DEPARTMENT AS D
  LEFT JOIN EMPLOYEE AS E ON D.Dept_ID = E.Dept_ID 
  WHERE E.Emp_ID IS NULL; 