CREATE DATABASE IF NOT EXISTS assignment_04;

USE assignment_04;

CREATE TABLE BOOK(
  Book_ID INT PRIMARY KEY,
  Book_Name VARCHAR(100),
  Author VARCHAR(100),
  Publisher VARCHAR(100),
  Category VARCHAR(50),
  Price INT,
  Publication_Year YEAR,
  Available_Copies INT
);

CREATE TABLE ISSUE(
  Issue_ID INT PRIMARY KEY,
  Book_ID INT,
  Student_ID INT,
  Issue_Date DATE,
  Return_Date DATE,
  Fine_Amount INT,
  Issue_Status VARCHAR(50),
  Foreign Key (Book_ID) REFERENCES BOOK(Book_ID)
);

INSERT INTO
  BOOK
VALUES
  (
    1,
    'Clean Code',
    'R. Martin',
    'Prentice',
    'Programming',
    650,
    2018,
    5
  ),
  (
    2,
    'SQL Mastery',
    'A. Beaulieu',
    'OReilly',
    'Database',
    300,
    2020,
    4
  ),
  (
    3,
    'Python Crash',
    'E. Matthes',
    'NoStarch',
    'Programming',
    800,
    2023,
    6
  ),
  (
    4,
    'DBMS Concepts',
    'H. Korth',
    'McGraw',
    'Database',
    900,
    2019,
    3
  ),
  (
    5,
    'C Basics',
    'D. Ritchie',
    'Pearson',
    'Programming',
    250,
    2015,
    7
  ),
  (
    6,
    'Net Security',
    'W. Stallings',
    'Pearson',
    'Networking',
    500,
    2021,
    4
  ),
  (
    7,
    'NoSQL Guide',
    'P. Sadalage',
    'Addison',
    'Database',
    550,
    2022,
    2
  ),
  (
    8,
    'AI Intro',
    'S. Russell',
    'Pearson',
    'AI',
    750,
    2021,
    3
  ),
  (
    9,
    'Java Core',
    'C. Horstmann',
    'Oracle',
    'Programming',
    450,
    2022,
    5
  ),
  (
    10,
    'OS Design',
    'A. Silberschatz',
    'Wiley',
    'Systems',
    600,
    2020,
    2
  );

INSERT INTO
  ISSUE
VALUES
  (
    101,
    1,
    1001,
    '2025-01-05',
    '2025-01-15',
    0,
    'Returned'
  ),
  (
    102,
    2,
    1002,
    '2025-01-10',
    '2025-01-28',
    80,
    'Returned'
  ),
  (103, 3, 1003, '2025-01-12', NULL, 0, 'Issued'),
  (
    104,
    1,
    1004,
    '2025-02-01',
    '2025-02-20',
    100,
    'Returned'
  ),
  (
    105,
    4,
    1005,
    '2025-02-05',
    '2025-02-14',
    0,
    'Returned'
  ),
  (106, 5, 1001, '2025-02-10', NULL, 120, 'Overdue'),
  (
    107,
    6,
    1006,
    '2025-02-15',
    '2025-02-25',
    50,
    'Returned'
  ),
  (108, 2, 1007, '2025-03-01', NULL, 0, 'Issued'),
  (
    109,
    7,
    1008,
    '2025-03-05',
    '2025-03-22',
    150,
    'Returned'
  ),
  (
    110,
    3,
    1009,
    '2025-03-10',
    '2025-03-18',
    0,
    'Returned'
  );

-- B
SELECT
  *
FROM
  BOOK
WHERE
  Category IN ('Programming', 'Database')
  AND (
    Price >= 300
    AND Price <= 800
  );

-- C
SELECT
  I.*,
  B.Book_Name,
  B.Author
FROM
  ISSUE AS I
  INNER JOIN BOOK AS B ON I.Book_ID = B.Book_ID;

-- D
SELECT
  COUNT(Issue_ID) AS Issues,
  SUM(Fine_Amount) AS Total_Fines,
  AVG(Fine_Amount) AS Avg_Fines
FROM
  ISSUE;

  -- E
  SELECT B.* FROM BOOK AS B WHERE NOT EXISTS (
    SELECT 1 FROM ISSUE AS I WHERE I.Book_ID = B.Book_ID
  );