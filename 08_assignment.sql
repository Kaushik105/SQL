CREATE DATABASE IF NOT EXISTS assignment_08;

USE assignment_08;

-- A
CREATE TABLE STUDENT (
  Student_ID INT PRIMARY KEY,
  Student_Name VARCHAR(100),
  Department VARCHAR(50),
  Semester INT,
  Admission_Year INT
);

CREATE TABLE RESULT (
  Result_ID INT PRIMARY KEY,
  Student_ID INT,
  Subject_Name VARCHAR(50),
  Full_Marks INT CHECK (Full_Marks > 0),
  Obtained_Marks INT CHECK (Obtained_Marks >= 0),
  Exam_Year INT,
  Grade VARCHAR(5),
  FOREIGN KEY (Student_ID) REFERENCES STUDENT(Student_ID)
);

INSERT INTO
  STUDENT
VALUES
  (1, 'Aarav', 'CS', 4, 2024),
  (2, 'Riya', 'CS', 4, 2024),
  (3, 'Kabir', 'IT', 4, 2024),
  (4, 'Neha', 'IT', 2, 2025),
  (5, 'Rohan', 'CS', 2, 2025),
  (6, 'Meera', 'ECE', 6, 2023),
  (7, 'Arjun', 'ECE', 6, 2023),
  (8, 'Ananya', 'ME', 4, 2024),
  (9, 'Vikram', 'CE', 2, 2025),
  (10, 'Priya', 'CS', 6, 2023);

INSERT INTO
  RESULT
VALUES
  (101, 1, 'DBMS', 100, 90, 2025, 'A'),
  (102, 2, 'DBMS', 100, 90, 2025, 'A'),
  (103, 3, 'DBMS', 100, 75, 2025, 'B'),
  (104, 4, 'DBMS', 100, 60, 2025, 'C'),
  (105, 1, 'OS', 100, 85, 2025, 'A'),
  (106, 3, 'OS', 100, 70, 2025, 'B'),
  (107, 5, 'OS', 100, 50, 2025, 'D'),
  (108, 2, 'SQL Lab', 50, 40, 2025, 'A'),
  (109, 4, 'SQL Lab', 50, 40, 2025, 'A'),
  (110, 6, 'SQL Lab', 50, 30, 2025, 'C');

-- B
SELECT
  DISTINCT S.*
FROM
  STUDENT AS S
  INNER JOIN RESULT AS R ON S.Student_ID = R.Student_ID
WHERE
  (R.Obtained_Marks / R.Full_Marks) > 0.75;

-- C
SELECT
  S.Student_Name,
  SUM(R.Obtained_Marks),
  SUM(R.Full_Marks)
FROM
  RESULT AS R
  INNER JOIN STUDENT AS S ON R.Student_ID = S.Student_ID
GROUP BY
  S.Student_ID,
  S.Student_Name;

-- D
SELECT
  R1.Subject_Name,
  S.Student_ID,
  S.Student_Name,
  R1.Obtained_Marks
FROM
  STUDENT AS S
  INNER JOIN RESULT AS R1 ON S.Student_ID = R1.Student_ID
WHERE
  R1.Obtained_Marks = (
    SELECT
      MAX(R2.Obtained_Marks)
    FROM
      RESULT AS R2
    WHERE
      R1.Subject_Name = R2.Subject_Name
  );

-- E
SELECT
  S.Student_ID,
  S.Student_Name,
  AVG(R1.Obtained_Marks / R1.Full_Marks * 100) AS Avg_Pct
FROM
  STUDENT AS S
  INNER JOIN RESULT AS R1 ON S.Student_ID = R1.Student_ID
GROUP BY
  S.Student_ID,
  S.Student_Name
HAVING
  AVG(R1.Obtained_Marks / R1.Full_Marks * 100) > (
    SELECT
      AVG(R2.Obtained_Marks / R2.Full_Marks * 100)
    FROM
      STUDENT AS S
      INNER JOIN RESULT AS R2 ON S.Student_ID = R2.Student_ID
  );